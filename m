From: "KFears" <kfearsoff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: patch gamepad pairing regression
Date: Sun, 10 Dec 2023 02:54:52 +0000
Message-ID: <273258.patch.cf97e6fb2b81@nixpkgs.nixlore.dev>
In-Reply-To: <273258@nixpkgs.nixlore.dev>
References: <273258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273258/commits/cf97e6fb2b8185d4a18a8afdf6ba0b2981d48227
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bluez releases 5.69 and 5.70 introduced the regression that makes
pairing Playstation 3/4/5 controllers impossible: the gamepad
disconnects after a few seconds. This patch fixes that.

See for more info: https://github.com/bluez/bluez/issues/614
---
 pkgs/os-specific/linux/bluez/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
index c6c7d9d0f509..8f9d9b30cc03 100644
--- a/pkgs/os-specific/linux/bluez/default.nix
+++ b/pkgs/os-specific/linux/bluez/default.nix
@@ -36,6 +36,12 @@ in stdenv.mkDerivation rec {
       url = "https://git.alpinelinux.org/aports/plain/main/bluez/max-input.patch?id=32b31b484cb13009bd8081c4106e4cf064ec2f1f";
       sha256 = "sha256-SczbXtsxBkCO+izH8XOBcrJEO2f7MdtYVT3+2fCV8wU=";
     })
+    # fixes Playstation controller pairing: https://github.com/bluez/bluez/issues/614
+    # should be fixed in next bluez release
+    (fetchpatch {
+      url = "https://github.com/BluezTestBot/bluez/commit/1608878095ba93f9e2385dde2cfdb1488ae6ebea.patch";
+      sha256 = "sha256-UUmYMHnxYrw663nEEC2mv3zj5e0omkLNejmmPUtgS3c=";
+    })
   ];
 
   buildInputs = [
