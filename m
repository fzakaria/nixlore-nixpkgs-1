From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix cross eval issues
Date: Mon, 09 Dec 2024 18:57:03 +0000
Message-ID: <362546.rc1876515540@nixpkgs.nixlore.dev>
In-Reply-To: <362546.patch.276fe40ff34d@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev> <362546.patch.276fe40ff34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546#discussion_r1876515540
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -47,6 +47,8 @@ let
>      else
>        targetPlatform.darwinMinVersion;
>  
> +  targetDarwinPlatform = if (targetPlatform.darwinPlatform != null) then targetPlatform.darwinPlatform else "null";

Is it really possible to get `targetPlatform.isDarwin && targetPlatform.darwinPlatform == null`?
