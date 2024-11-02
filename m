From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] The OracleJDK Dehaunting
Date: Sat, 02 Nov 2024 19:25:49 +0000
Message-ID: <353043.rc1826710775@nixpkgs.nixlore.dev>
In-Reply-To: <353043.patch.d6eb9f15156c@nixpkgs.nixlore.dev>
References: <353043@nixpkgs.nixlore.dev> <353043.patch.d6eb9f15156c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353043#discussion_r1826710775
X-GitHub-Login: emilazy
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

This presumably wants OpenJDK 8, and seemingly with JavaFX going by 294f667121f54f0ba5f77aedb38a0a9fa90bfa0f, which we do not support for OpenJDK 8, since AIUI it was not FOSS then; maybe Zulu or something might ship it? Also, following the `requireFile` instructions, I had to click on “Previous Version” 11 times to reach the download page for the corresponding version from January 2021. I think we ought to ditch this effectively‐unmaintained proprietary Oracle package too.

cc @ardumont who is listed as maintainer and @Ma27 who did the past several updates and who, in a commit message, said “I don't think that we should keep obviously unmaintained software that interacts with database systems.” :)
