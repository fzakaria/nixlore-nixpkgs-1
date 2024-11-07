From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: Workaround Hydra darwin build problem
Date: Thu, 07 Nov 2024 18:35:08 +0000
Message-ID: <354192.rc1833178048@nixpkgs.nixlore.dev>
In-Reply-To: <354192.patch.8dfed1b9a444@nixpkgs.nixlore.dev>
References: <354192@nixpkgs.nixlore.dev> <354192.patch.8dfed1b9a444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354192#discussion_r1833178048
X-GitHub-Login: emilazy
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

This should probably be `buildPlatform`, right?
