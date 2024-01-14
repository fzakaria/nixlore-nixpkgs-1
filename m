From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sun, 14 Jan 2024 23:56:36 +0000
Message-ID: <276050.rc1451829059@nixpkgs.nixlore.dev>
In-Reply-To: <276050.rc1451649030@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.rc1451649030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451829059
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
> @@ -0,0 +1,340 @@
> [...]
> +    code = load_code(
> +        "get-pubspec-lock.nix",
> +        flutter_compact_version=flutter_compact_version,
> +        flutter_src=flutter_src)
> +
> +    stderr = nix_build_to_fail(code)
> +
> +    pattern = re.compile(r"For full logs, run '+(.+?)'\.\n")

Ahh I'm not sure which way is better.
For now I'll change to @hacker1024 's method since we already do it this way to get Flutter's source.
