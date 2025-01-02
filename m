From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singular, gfan: fix the same clang-19 error
Date: Thu, 02 Jan 2025 10:53:01 +0000
Message-ID: <370174.rc1900754141@nixpkgs.nixlore.dev>
In-Reply-To: <370174.rc1900738287@nixpkgs.nixlore.dev>
References: <370174@nixpkgs.nixlore.dev> <370174.rc1900738287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370174#discussion_r1900754141
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/singular/package.nix b/pkgs/by-name/si/singular/package.nix
> @@ -173,6 +183,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    enableParallelBuilding = true;
> +  __darwinAllowLocalNetworking = true;

Ah, yes, I remember asking Feyorsh to remove it because I thought it was a leftover there too. If someone else needed it, I think we should keep it.
