From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: drop dependency on git
Date: Tue, 07 Jan 2025 15:48:34 +0000
Message-ID: <371835.rc1905661006@nixpkgs.nixlore.dev>
In-Reply-To: <371835.rc1905644127@nixpkgs.nixlore.dev>
References: <371835@nixpkgs.nixlore.dev> <371835.rc1905644127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371835#discussion_r1905661006
X-GitHub-Login: lf-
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

glancing quickly at the code, i *think* we can safely reimplement "is it a git repo at all" in bash. knowing where the toplevel is is more dubious but you should be able to determine if a directory is a git repo at all even in the presence of worktrees and other magic. i believe it is always the case that .git exists in *some* parent. and this should be adequate for simply determining if you need git in the first place (and if you should use the code for git that exists, as-is, unchanged).

one would have to check the git code for if there's other cases.
