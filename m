From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Sun, 31 Dec 2023 16:39:53 +0000
Message-ID: <277811.rc1438907195@nixpkgs.nixlore.dev>
In-Reply-To: <277811.rc1438863796@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.rc1438863796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1438907195
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20451,6 +20451,8 @@ with pkgs;
>  
>    yodl = callPackage ../development/tools/misc/yodl { };
>  
> +  yourkit-java = callPackage ../development/tools/yourkit-java { };
> +

I made `jre` an overridable argument to the derivation definition instead to provide more flexibility to the users but simultaneously make it necessary to add a top-level entry explicitly. As a result, moving to `by-name` seems less appealing.
