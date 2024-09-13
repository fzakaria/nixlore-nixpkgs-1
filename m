From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clps2c-compiler: init at 1.0.1
Date: Fri, 13 Sep 2024 19:59:10 +0000
Message-ID: <339716.rc1759423935@nixpkgs.nixlore.dev>
In-Reply-To: <339716.rc1745230544@nixpkgs.nixlore.dev>
References: <339716@nixpkgs.nixlore.dev> <339716.rc1745230544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339716#discussion_r1759423935
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
> @@ -42,7 +42,11 @@ dotnetConfigureHook() {
>          if [[ -n "${keepNugetConfig-}" ]]; then
>              # If we're keeping the existing configs, we'll add _nix everywhere,
>              # in case sources are cleared.
> -            dotnet nuget add source "$nugetSource" -n _nix --configfile "$config"
> +            if grep -q "$nugetSource" "$config"; then

This works, but seems hackier than just fixing `dotnetConfigureHook`

```patch
diff --git a/pkgs/by-name/cl/clps2c-compiler/package.nix b/pkgs/by-name/cl/clps2c-compiler/package.nix
index c09087f5eca9..275cf4c2ea7e 100644
--- a/pkgs/by-name/cl/clps2c-compiler/package.nix
+++ b/pkgs/by-name/cl/clps2c-compiler/package.nix
@@ -38,7 +38,19 @@ buildDotnetModule rec {
     keystone-src
   ];

-  sourceRoot = ".";
+  sourceRoot = "sources";
+
+  preUnpack = ''
+    mkdir sources
+  '';
+
+  postUnpack = ''
+    # Required for mv to work
+    chmod 755 -R CLPS2C-Compiler
+    chmod 755 -R keystone
+    mv CLPS2C-Compiler sources
+    mv keystone sources
+  '';

   patches = [
     ./patches/dont_trim_leading_newline.patch
```
I have this in a separate branch for now if you want to look at it https://github.com/Gigahawk/nixpkgs/tree/clps2c-compiler-sources-workaround
