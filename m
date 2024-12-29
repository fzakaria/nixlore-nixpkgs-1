From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: usbmuxd2 on unstable
Date: Sun, 29 Dec 2024 07:05:35 +0000
Message-ID: <368973.c2564634744@nixpkgs.nixlore.dev>
In-Reply-To: <368973@nixpkgs.nixlore.dev>
References: <368973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368973#issuecomment-2564634744
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it needs `#include <algorithm>` in `usbmuxd2/Muxer.cpp`
insert missing include
```diff
diff --git a/pkgs/by-name/us/usbmuxd2/package.nix b/pkgs/by-name/us/usbmuxd2/package.nix
index 4d3ac3daa3d5..bc59845f5e10 100644
--- a/pkgs/by-name/us/usbmuxd2/package.nix
+++ b/pkgs/by-name/us/usbmuxd2/package.nix
@@ -53,6 +53,8 @@ clangStdenv.mkDerivation rec {
   postPatch = ''
     # Checking for libgeneral version still fails
     sed -i 's/libgeneral >= $LIBGENERAL_MINVERS_STR/libgeneral/' configure.ac
+
+    sed -i 1i'#include <algorithm>' usbmuxd2/Muxer.cpp
   '';
 
   nativeBuildInputs = [
```
can you file an issue at https://github.com/tihmstar/usbmuxd2 stating the build fails with clang-19 due to the missing include?
