From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 22:02:13 +0000
Message-ID: <369988.rc1919296940@nixpkgs.nixlore.dev>
In-Reply-To: <369988.rc1919180076@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.rc1919180076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919296940
X-GitHub-Login: reckenrode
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

Most of the major changes were adapted from the previous patch set. Behavior should be unchanged. There’s also a risk that if we report something unusual that it will confuse or break linker version detection.
