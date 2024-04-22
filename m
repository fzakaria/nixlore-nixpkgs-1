From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: move packages into their own modules
Date: Mon, 22 Apr 2024 14:54:28 +0000
Message-ID: <305864.rc1574899887@nixpkgs.nixlore.dev>
In-Reply-To: <305864.rc1574006940@nixpkgs.nixlore.dev>
References: <305864@nixpkgs.nixlore.dev> <305864.rc1574006940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305864#discussion_r1574899887
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -28,9 +26,12 @@ let
> [...]
> +    callPackage = self.callPackage;
> +    directory = ./pkgs;
> +  } // (let inherit (self) mkDerivation; in {
> +
> +  inherit defaultMakeFlags fetchNetBSD netbsdSetupHook;
>  
>    # Why do we have splicing and yet do `nativeBuildInputs = with self; ...`?
>    #

updated
