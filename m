From: "greg-compass" <greg-compass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Libsystem`: `tar -xzf $downloadedFile` fails because file has been moved to `$renamed`
Date: Fri, 22 Mar 2024 17:35:44 +0000
Message-ID: <297765.c2015578595@nixpkgs.nixlore.dev>
In-Reply-To: <297765@nixpkgs.nixlore.dev>
References: <297765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297765#issuecomment-2015578595
X-GitHub-Login: greg-compass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure? Because editing the line you called out in my local checkout has allowed it to build just fine and move on past that error.

```patch
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
index c9cc99a6550e..6f73f63a081a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
@@ -18,7 +18,7 @@ let
       mkdir -p $out/src/OpenDirectory
 
       cd $out
-      tar -xzf $downloadedFile --strip-components=1
+      tar -xzf $renamed --strip-components=1
       rm -r $out/src/libm
 
       # If `src/opendirectory` and `src/OpenDirectory` refer to different
```
