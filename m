From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] displaylink: switch to `makeBinaryWrapper`
Date: Wed, 31 Jan 2024 17:07:26 +0000
Message-ID: <285313.patch.cacc44a576ea@nixpkgs.nixlore.dev>
In-Reply-To: <285313@nixpkgs.nixlore.dev>
References: <285313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285313/commits/cacc44a576eafdf70001377d465fb52e776b0dff
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/displaylink/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
index d2b918d32901..ddba18dfea48 100644
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ b/pkgs/os-specific/linux/displaylink/default.nix
@@ -4,7 +4,7 @@
 , util-linux
 , libusb1
 , evdi
-, makeWrapper
+, makeBinaryWrapper
 , requireFile
 }:
 
@@ -38,7 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  nativeBuildInputs = [ unzip makeWrapper ];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    unzip
+  ];
 
   unpackPhase = ''
     runHook preUnpack
