From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wiiuse: split out dev (and other) outputs to make library output slightly leaner
Date: Sat, 04 Jan 2025 10:46:18 +0000
Message-ID: <370819.patch.5236acf79133@nixpkgs.nixlore.dev>
In-Reply-To: <370819@nixpkgs.nixlore.dev>
References: <370819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370819/commits/5236acf7913343c46eb27b3afc44a22074bd56de
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wiiuse/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/wiiuse/default.nix b/pkgs/development/libraries/wiiuse/default.nix
index 1c9b78a2b9c7..606dd201f324 100644
--- a/pkgs/development/libraries/wiiuse/default.nix
+++ b/pkgs/development/libraries/wiiuse/default.nix
@@ -21,6 +21,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-l2CS//7rx5J3kI32yTSp0BDtP0T5+riLowtnxnfAotc=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+    "lib"
+  ];
+
   patches = [
     # Fix `.pc` files's double prefixes:
     #   https://github.com/wiiuse/wiiuse/pull/153
