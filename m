From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Sat, 29 Jun 2024 17:51:20 +0000
Message-ID: <280482.rc1659919239@nixpkgs.nixlore.dev>
In-Reply-To: <280482.patch.eac595161a60@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev> <280482.patch.eac595161a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#discussion_r1659919239
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -12,6 +32,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-zvoN+8Sx6qpVg2JeRLOIH1ehfl3tFTv7r5wQZ44Qsbc=";
>    };
>  
> +  patches = lib.optional withOpenCL (substituteAll {

use `lib.optionals` here, with a list
