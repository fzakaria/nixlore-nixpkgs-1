From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: eliminate exceptions
Date: Tue, 26 Dec 2023 05:29:22 +0000
Message-ID: <276800.rc1436249048@nixpkgs.nixlore.dev>
In-Reply-To: <276800.patch.576c4f4af509@nixpkgs.nixlore.dev>
References: <276800@nixpkgs.nixlore.dev> <276800.patch.576c4f4af509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276800#discussion_r1436249048
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -480,6 +480,7 @@ let
>      };
>  
>      meta = with lib; {
> +      badPlatforms = lib.optionals cudaSupport lib.platforms.darwin;

This was required because of the "missing attribute cudnn_8_6"
