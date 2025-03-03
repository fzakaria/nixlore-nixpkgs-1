From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.8-1 -> 1.0.8-4
Date: Mon, 03 Mar 2025 07:06:01 +0000
Message-ID: <385076.rc1976972383@nixpkgs.nixlore.dev>
In-Reply-To: <385076.patch.5c22fc7391ce@nixpkgs.nixlore.dev>
References: <385076@nixpkgs.nixlore.dev> <385076.patch.5c22fc7391ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385076#discussion_r1976972383
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -45,6 +45,12 @@ stdenv.mkDerivation rec {
>      yarn --offline compile
>    '';
>  
> +  # We do it in postPatch, since it needs to be fixed before buildPhase
> +  postPatch = ''
> +    substituteInPlace bin/fish-lsp \

Why not `patchShebangs`?
