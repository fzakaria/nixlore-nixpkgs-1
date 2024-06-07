From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 02:55:36 +0000
Message-ID: <317772.rc1630567489@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630468833@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630468833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630567489
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
> @@ -33,7 +34,7 @@ let
>      systems
>      ;
>  
> -  pkgs = packageSet (recursiveUpdate { system = "x86_64-linux"; config.allowUnsupportedSystem = true; } nixpkgsArgs);
> +  pkgs = packageSet (recursiveUpdate { inherit system; config.allowUnsupportedSystem = true; } nixpkgsArgs);

No I mean if you leave the hardcoded `x86_64-linux` value here. Testing it without building at least, evaluation works:
```diff
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index a1dcc3e9f334..99bccd4910aa 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -34,7 +34,7 @@ let
     systems
     ;
 
-  pkgs = packageSet (recursiveUpdate { inherit system; config.allowUnsupportedSystem = true; } nixpkgsArgs);
+  pkgs = packageSet (recursiveUpdate { system = "x86_64-linux"; config.allowUnsupportedSystem = true; } nixpkgsArgs);
 
   hydraJob' = if scrubJobs then hydraJob else id;
```
```
$ nix flake check --system aarch64-linux
...
<starts trying to build>
```
