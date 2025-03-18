From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ynetd: add pow-solver to hardened
Date: Tue, 18 Mar 2025 03:14:15 +0000
Message-ID: <390843.patch.3bd9ca0e3bce@nixpkgs.nixlore.dev>
In-Reply-To: <390843@nixpkgs.nixlore.dev>
References: <390843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390843/commits/3bd9ca0e3bce46b547886514b8cd7d133c5339d8
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yn/ynetd/hardened.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/yn/ynetd/hardened.nix b/pkgs/by-name/yn/ynetd/hardened.nix
index f5188810d593..79505073feb7 100644
--- a/pkgs/by-name/yn/ynetd/hardened.nix
+++ b/pkgs/by-name/yn/ynetd/hardened.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  openssl,
   stdenv,
   fetchurl,
 }:
@@ -12,9 +13,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hUEZZEulmaV3KfKOqE1wl7y4SRUn2/HoOjVDabk5+YA=";
   };
 
+  buildInputs = [ openssl ];
+
+  makeFlags = [
+    "ynetd"
+    "pow-solver"
+  ];
+
   installPhase = ''
     runHook preInstall
     install -Dm755 ynetd $out/bin/ynetd
+    install -Dm755 pow-solver $out/bin/pow-solver
     runHook postInstall
   '';
 
