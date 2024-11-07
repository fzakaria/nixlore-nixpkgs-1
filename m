From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: Workaround Hydra darwin build problem
Date: Thu, 07 Nov 2024 23:42:32 +0000
Message-ID: <354192.rc1833509566@nixpkgs.nixlore.dev>
In-Reply-To: <354192.rc1833178048@nixpkgs.nixlore.dev>
References: <354192@nixpkgs.nixlore.dev> <354192.rc1833178048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354192#discussion_r1833509566
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -190,6 +190,24 @@ let
>      '';
>    };
>  
> +  ninja' =
> +    if stdenv.hostPlatform.isDarwin then

Darwin to Darwin cross-compilation was fixed in https://github.com/NixOS/nixpkgs/pull/346043.
