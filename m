From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 13:07:51 +0000
Message-ID: <296581.rc1527504071@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.9c98c7e54da6@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.9c98c7e54da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527504071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -68,6 +68,10 @@ python3.pkgs.buildPythonApplication rec {
>  
>      # Nixpkgs cctools does not have bitcode support.
>      ./006-disable-bitcode.patch
> +
> +  ] ++ lib.optionals stdenv.isFreeBSD [

Can we make this unconditional somehow? otherwise it could easily stop applying on update.
