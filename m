From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: drop dependency on git
Date: Tue, 07 Jan 2025 15:39:41 +0000
Message-ID: <371835.rc1905647900@nixpkgs.nixlore.dev>
In-Reply-To: <371835.rc1905644127@nixpkgs.nixlore.dev>
References: <371835@nixpkgs.nixlore.dev> <371835.rc1905644127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371835#discussion_r1905647900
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

> Another option would be to remove git from here and add a check in the script if we have git installed otherwise fail

This is actually what I was going to do initially but got lazy and did the easiest thing. But considering this is an issue I think it is better to implement this check, it should be easy anyway.
