From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-injection-tester: init at dbcf85f
Date: Tue, 28 Jan 2025 11:17:35 +0000
Message-ID: <377489.rc1931984269@nixpkgs.nixlore.dev>
In-Reply-To: <377489.rc1931716543@nixpkgs.nixlore.dev>
References: <377489@nixpkgs.nixlore.dev> <377489.rc1931716543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377489#discussion_r1931984269
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -963,6 +963,8 @@ with pkgs;
>  
>    bikeshed = python3Packages.callPackage ../applications/misc/bikeshed { };
>  
> +  command-injection-tester = python3Packages.callPackage ../applications/misc/command-injection-tester { };
> +

I just moved the package into `pkgs/by-name` and removed the line in `all-packages.nix` and it built correctly, I think. Did you encounter any problems with that?

```patch
diff --git a/pkgs/applications/misc/command-injection-tester/default.nix b/pkgs/by-name/co/command-injection-tester/package.nix
similarity index 100%
rename from pkgs/applications/misc/command-injection-tester/default.nix
rename to pkgs/by-name/co/command-injection-tester/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93a67f6c0e6e..24ca4786cd2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -963,8 +963,6 @@ with pkgs;
 
   bikeshed = python3Packages.callPackage ../applications/misc/bikeshed { };
 
-  command-injection-tester = python3Packages.callPackage ../applications/misc/command-injection-tester { };
-
   davinci-resolve-studio = callPackage ../by-name/da/davinci-resolve/package.nix { studioVariant = true; };
 
   dehinter = with python3Packages; toPythonApplication dehinter;
```
