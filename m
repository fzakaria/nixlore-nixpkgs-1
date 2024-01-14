From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sun, 14 Jan 2024 03:46:13 +0000
Message-ID: <276050.rc1451649030@nixpkgs.nixlore.dev>
In-Reply-To: <276050.patch.8710f4654443@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.patch.8710f4654443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451649030
X-GitHub-Login: hacker1024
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

Seems a bit hacky to depend on a human-readable message here. There's already been [recent debate](https://discourse.nixos.org/t/37986) over whether the ``` markers from `nix-instantiate` are a stable API; I don't think many would argue that this message is stable.

IIRC, it usually says to call `nix log <derivation>`? So we could just code that manually.

I'm not to sure this should even be done in a derivation, though. Why not do `pub get` normally in a temporary directory? Another option is to pull the `pubspec.lock` out of a SDK tarball, as those include it already. Piping curl into tar should only download as much as it needs until it reaches the file in question.
