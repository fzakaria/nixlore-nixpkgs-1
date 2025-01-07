From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: drop dependency on git
Date: Tue, 07 Jan 2025 15:37:12 +0000
Message-ID: <371835.rc1905644127@nixpkgs.nixlore.dev>
In-Reply-To: <371835.patch.cb4072b1842e@nixpkgs.nixlore.dev>
References: <371835@nixpkgs.nixlore.dev> <371835.patch.cb4072b1842e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371835#discussion_r1905644127
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-option/package.nix b/pkgs/by-name/ni/nixos-option/package.nix
> @@ -57,7 +57,7 @@ stdenvNoCC.mkDerivation {
>        --prefix PATH : ${
>          lib.makeBinPath [
>            coreutils
> -          git
> +          gitMinimal

Another option would be to remove `git` from here and add a check in the script if we have `git` installed otherwise fail (it is only used for the `--flake` case). This may be a better option because no tooling in Nix brings `git` as a dependency (e.g.: `nixos-rebuild`).
