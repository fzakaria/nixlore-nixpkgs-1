From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] The OracleJDK Dehaunting
Date: Sat, 02 Nov 2024 20:57:49 +0000
Message-ID: <353043.rc1826812297@nixpkgs.nixlore.dev>
In-Reply-To: <353043.rc1826710775@nixpkgs.nixlore.dev>
References: <353043@nixpkgs.nixlore.dev> <353043.rc1826710775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353043#discussion_r1826812297
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15710,9 +15685,7 @@ with pkgs;
>  
>    spirv-llvm-translator = callPackage ../development/compilers/spirv-llvm-translator { };
>  
> -  sqldeveloper = callPackage ../development/tools/database/sqldeveloper {
> -    jdk = oraclejdk;
> -  };
> +  sqldeveloper = callPackage ../development/tools/database/sqldeveloper { };

Wow, past sins dug up I guess.

I had a use-case for that (Oracle DB for $customer and decent query plan integration for it), but that's not the case since ~2021, i.e. since I don't push updates for this. Given that nobody else seems to care... I'd say kill it with fire.
