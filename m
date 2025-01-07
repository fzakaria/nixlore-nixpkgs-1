From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: drop dependency on git
Date: Tue, 07 Jan 2025 16:13:14 +0000
Message-ID: <371835.rc1905705223@nixpkgs.nixlore.dev>
In-Reply-To: <371835.rc1905644127@nixpkgs.nixlore.dev>
References: <371835@nixpkgs.nixlore.dev> <371835.rc1905644127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371835#discussion_r1905705223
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

There exist non-git flakes. People could very conceivably want to be using the tool on such flakes without git installed, say, in the default configuration where you put your config in /etc/nixos

That's why I'm suggesting we could detect if we need git to do the thing at all before simply using git as before.
