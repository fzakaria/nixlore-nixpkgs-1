From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sun, 14 Jan 2024 14:46:54 +0000
Message-ID: <276050.rc1451746894@nixpkgs.nixlore.dev>
In-Reply-To: <276050.rc1451649030@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.rc1451649030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451746894
X-GitHub-Login: lucasew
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

Doing in a derivation avoids the mess of filling `~/.pub` for example and forces it to download the dependencies.

BTW another, simpler, approach is the following:
- Get the derivation path using `nix eval .#package.drvPath`
- Build the derivation with `nix-store -r /nix/store/thatderivation.drv`
- Get the logs of the build using `nix log /nix/store/thatderivation.drv` then the rest is parse work basically.
