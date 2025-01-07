From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: drop dependency on git
Date: Tue, 07 Jan 2025 15:56:17 +0000
Message-ID: <371835.rc1905672781@nixpkgs.nixlore.dev>
In-Reply-To: <371835.rc1905644127@nixpkgs.nixlore.dev>
References: <371835@nixpkgs.nixlore.dev> <371835.rc1905644127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371835#discussion_r1905672781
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

> how much do we need git for anyway? just checking if it's a git repo at all or?

Yes.

> glancing quickly at the code, i think we can safely reimplement "is it a git repo at all" in bash.

Not sure if it is worth it. The user need to have `git` installed anyway if they're using a Flake inside a git repository. This is why I think just adding the check for `git` and failing if not installed would be better to do.
