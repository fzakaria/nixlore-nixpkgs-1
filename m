From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpp: fix build with clang 16
Date: Fri, 10 Nov 2023 01:18:29 +0000
Message-ID: <266390.rc1388760019@nixpkgs.nixlore.dev>
In-Reply-To: <266390.patch.7b9f87ff7189@nixpkgs.nixlore.dev>
References: <266390@nixpkgs.nixlore.dev> <266390.patch.7b9f87ff7189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266390#discussion_r1388760019
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mcpp/default.nix b/pkgs/development/compilers/mcpp/default.nix
> @@ -14,6 +14,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash= "sha256-T4feegblOeG+NU+c+PAobf8HT8KDSfcINkRAa1hNpkY=";
>    };
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isUnix ''

Use a patch file instead.
