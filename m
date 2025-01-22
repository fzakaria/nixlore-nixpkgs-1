From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPackageOption: add defaultText option
Date: Wed, 22 Jan 2025 19:36:18 +0000
Message-ID: <375424.rc1925864810@nixpkgs.nixlore.dev>
In-Reply-To: <375424.patch.27f79a9daa9c@nixpkgs.nixlore.dev>
References: <375424@nixpkgs.nixlore.dev> <375424.patch.27f79a9daa9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375424#discussion_r1925864810
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/declare-mkPackageOption.nix b/lib/tests/modules/declare-mkPackageOption.nix
> @@ -48,6 +48,10 @@ in
>        pkgsText = "myPkgs";
>      };
>  
> +    packageWithDefaultText = lib.mkPackageOption pkgs "hello" {
> +      defaultText = lib.literalExpression "if config.useGo then pkgs.hello-go else pkgs.hello";
> +    };

This needs a counterpart in `lib/tests/modules.sh`. Otherwise it won't be evaluated and checked.
