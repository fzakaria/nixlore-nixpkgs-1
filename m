From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: move packages into their own modules
Date: Mon, 22 Apr 2024 01:21:14 +0000
Message-ID: <305864.rc1574006940@nixpkgs.nixlore.dev>
In-Reply-To: <305864.patch.f0b2aa735403@nixpkgs.nixlore.dev>
References: <305864@nixpkgs.nixlore.dev> <305864.patch.f0b2aa735403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305864#discussion_r1574006940
X-GitHub-Login: Ericson2314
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

This comment is now partially addressed, and should be combined with the "Overridden arguments avoid cross package-set..." comment in FreeBSD's `default.nix`. We put the combined comment in one place, and reference it in the other place.
