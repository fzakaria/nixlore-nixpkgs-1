From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ebtks: fix build on darwin, refactor
Date: Sun, 21 Jan 2024 18:55:35 +0000
Message-ID: <282666.rc1461056626@nixpkgs.nixlore.dev>
In-Reply-To: <282666.patch.1dfbb1e1f76a@nixpkgs.nixlore.dev>
References: <282666@nixpkgs.nixlore.dev> <282666.patch.1dfbb1e1f76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282666#discussion_r1461056626
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/ebtks/package.nix b/pkgs/by-name/eb/ebtks/package.nix
> @@ -22,8 +22,10 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [ "-DLIBMINC_DIR=${libminc}/lib/cmake" ];
>  
> +  env.CXXFLAGS = lib.optionalString stdenv.cc.isClang "-Wno-register";

I'm not very happy with this patch, I'll probably replace it with `postPatch` soon.
