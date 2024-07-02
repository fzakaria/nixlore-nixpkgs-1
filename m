From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: fix Darwin builds
Date: Tue, 02 Jul 2024 22:17:51 +0000
Message-ID: <324137.r2154964005@nixpkgs.nixlore.dev>
In-Reply-To: <324137@nixpkgs.nixlore.dev>
References: <324137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324137#pullrequestreview-2154964005
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

pinning clang is not necessary but mealie-crfpp doesn't configure doesn't respect CXXFLAGS in the configure stage so need to patch the Makefile to ensure that `-std=c++14` is used, which still allows the register keyword.

suggested changes to master
```diff
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 6646a8ec0980..abdcc3ef520f 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -31,6 +31,13 @@ let
       rev = "c56dd9f29469c8a9f34456b8c0d6ae0476110516";
       hash = "sha256-XNps3ZApU8m07bfPEnvip1w+3hLajdn9+L5+IpEaP0c=";
     };
+
+    # can remove once the register keyword is removed from source files
+    # configure overwrites CXXFLAGS so patch it in the Makefile
+    postConfigure = lib.optionalString stdenv.cc.isClang ''
+      substituteInPlace Makefile \
+        --replace-fail "CXXFLAGS = " "CXXFLAGS = -std=c++14 "
+    '';
   };
 in pythonpkgs.buildPythonPackage rec {
   pname = "mealie";
```
