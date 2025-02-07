From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Fri, 07 Feb 2025 13:50:09 +0000
Message-ID: <380092.rc1946555032@nixpkgs.nixlore.dev>
In-Reply-To: <380092.rc1946543815@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev> <380092.rc1946543815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#discussion_r1946555032
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
> @@ -37,7 +37,7 @@
>    settings ? { },
>    plugins ? { },
>    flavors ? { },
> -  initLua ? null,
> +  mainLua ? null,

```diff
diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
index 7e63139196c4..392a003fd915 100644
--- a/pkgs/by-name/ya/yazi/package.nix
+++ b/pkgs/by-name/ya/yazi/package.nix
@@ -37,9 +37,12 @@
   settings ? { },
   plugins ? { },
   flavors ? { },
+  initLua ? null,
   mainLua ? null,
 }:
 
+assert initLua != null -> "initLua is deprecated, please use mainLua instead";
+
 let
   runtimePaths = [ file ] ++ optionalDeps ++ extraPackages;
 

```

Is this good? It's been a while since I've done an assertion, so I kind of forgot how they work exactly
