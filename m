From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: 2.5.0 -> 2.6.0
Date: Tue, 03 Sep 2024 10:11:26 +0000
Message-ID: <339213.c2326133682@nixpkgs.nixlore.dev>
In-Reply-To: <339213@nixpkgs.nixlore.dev>
References: <339213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339213#issuecomment-2326133682
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is cmake for? I don't see any CMakeList.txt in source. You shouldn't worry about if meson needs cmake. Nix will solve it.

It fails during build phase:

```
jue@baxxter ~/P/nixpkgs (bump-horizon-eda) [1]> git diff
diff --git a/pkgs/applications/science/electronics/horizon-eda/base.nix b/pkgs/applications/science/electronics/horizon-eda/base.nix
index d39fc83823a2..e303c21e21ca 100644
--- a/pkgs/applications/science/electronics/horizon-eda/base.nix
+++ b/pkgs/applications/science/electronics/horizon-eda/base.nix
@@ -35,7 +35,7 @@ rec {
   nativeBuildInputs = [
     meson
     ninja
-    cmake
+    #cmake
     pkg-config
   ];
jue@baxxter ~/P/nixpkgs (bump-horizon-eda)> nix build .#horizon-eda
warning: Git tree '/home/jue/Projects/nixpkgs' is dirty
error: builder for '/nix/store/0jvy8rs1s5kdykv556d4hnmafznd6zz9-horizon-eda-2.6.0.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency librsvg-2.0 found: YES 2.58.2
       > Run-time dependency libarchive found: YES 3.7.4
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency opencascade found: NO (tried cmake)
       > Run-time dependency oce found: NO
       >
       > meson.build:28:18: ERROR: Dependency lookup for OCE with method 'cmake' failed: CMake binary for machine host machine not found. Giving up.
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/0jvy8rs1s5kdykv556d4hnmafznd6zz9-horizon-eda-2.6.0.drv'.
```
