From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn3
Date: Sat, 19 Oct 2024 22:42:21 +0000
Message-ID: <349012.c2424257977@nixpkgs.nixlore.dev>
In-Reply-To: <349012@nixpkgs.nixlore.dev>
References: <349012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349012#issuecomment-2424257977
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Til those PRs are merged, one can simply patch the sources since it's just a missing `#include`:
```diff
diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
index 9473277d291f..26c5bbd994c8 100644
--- a/pkgs/tools/networking/openvpn3/default.nix
+++ b/pkgs/tools/networking/openvpn3/default.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-Weyb+rcx04mpDdcL7Qt4O+PvPf5MLPAP/Uy+8qoNXbQ=";
   };
 
+  patches = [ ./fix-tests.patch ];
+
   postPatch = ''
     rm -r ./vendor/googletest
     cp -r ${gtest.src} ./vendor/googletest
```
There `fix-tests.patch` contains:
```diff
diff --git a/src/tests/unit/machine-id.cpp b/src/tests/unit/machine-id.cpp
index 8131947..a875743 100644
--- a/src/tests/unit/machine-id.cpp
+++ b/src/tests/unit/machine-id.cpp
@@ -15,6 +15,7 @@
 #include "build-config.h"
 
 #include <iostream>
+#include <iomanip>
 #include <fstream>
 #include <string>
 #include <vector>

```
