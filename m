From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 12:01:25 +0000
Message-ID: <424987.rc2204726465@nixpkgs.nixlore.dev>
In-Reply-To: <424987.rc2204712967@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev> <424987.rc2204712967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#discussion_r2204726465
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,11 +1,13 @@
> [...]
>    bun,
>    fetchFromGitHub,
>    fetchurl,
> +  installShellCompletions ? stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform,
> +  installShellFiles,
> +  lib,
>    nix-update-script,
> +  stdenvNoCC,

I usually group inputs in the following order and sort each group alphabetically:
```nix
{
  lib,
  stdenv,
  <fetchers>,
  <builders>,
  <build inputs>,
  <others>,
}
```
That said, I realize I didn’t fully follow this convention in this package 🙄.

@acid-bong, do you know if there’s an official guideline or specification for input ordering?
