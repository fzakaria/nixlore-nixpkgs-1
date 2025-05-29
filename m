From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Thu, 29 May 2025 21:55:27 +0000
Message-ID: <411842.rc2114808772@nixpkgs.nixlore.dev>
In-Reply-To: <411842.rc2114662564@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.rc2114662564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2114808772
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  stdenv,
> +  fetchurl,
> +  rpmextract,
> +  libjpeg,
> +  cups,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "epson_201310w";

also it will break neighbor packages naming tradition (`epson_201207w`, `epson_201401w`, `epson_201106w`). If we decide that it makes more sense to rename it so we should make convention about naming all neighbor packages. and it's really bad idea to use something like `epson_${printer_model}` because `epson_201207w` for example have a lot of printer models supported.
