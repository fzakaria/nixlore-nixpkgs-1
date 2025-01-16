From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 20:50:57 +0000
Message-ID: <369988.rc1919180076@nixpkgs.nixlore.dev>
In-Reply-To: <369988.r2557251369@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.r2557251369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919180076
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0015-Set-the-version-string-in-the-build.patch b/pkgs/by-name/ld/ld64/patches/0015-Set-the-version-string-in-the-build.patch
> @@ -0,0 +1,41 @@
> [...]
> + )
> +
> ++version_string_cpp = configure_file(
> ++    capture : true,
> ++    command : [
> ++        find_program('bash', native : true),
> ++        '-c',
> ++        'echo \'extern const char ld_classicVersionString[] = "@(#)PROGRAM:ld PROJECT:ld64-' + meson.project_version() + '\\n";\''

Since we’re making some non‐trivial modifications, do we maybe want to include some sort of indicator of that in the version string – a `-nixpkgs` suffix or something?
