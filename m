From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/41] elmPackages.elm: fix build failure on darwin
Date: Mon, 27 May 2024 19:23:40 +0000
Message-ID: <315167.patch.9dd7a8222cac@nixpkgs.nixlore.dev>
In-Reply-To: <315167@nixpkgs.nixlore.dev>
References: <315167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315167/commits/9dd7a8222cac2e2174f6e6db44993fbb0d8a9f19
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches `crypton-x509-system` to use the full path to the `security`
binary.
---
 pkgs/development/haskell-modules/configuration-darwin.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index ee3f0503d994..86d0961be983 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -110,6 +110,12 @@ self: super: ({
         substituteInPlace System/X509/MacOS.hs --replace security /usr/bin/security
       '' + (drv.postPatch or "");
     }) super.x509-system;
+  crypton-x509-system = overrideCabal (drv:
+    lib.optionalAttrs (!pkgs.stdenv.cc.nativeLibc) {
+      postPatch = ''
+        substituteInPlace System/X509/MacOS.hs --replace security /usr/bin/security
+      '' + (drv.postPatch or "");
+    }) super.crypton-x509-system;
 
   # https://github.com/haskell-foundation/foundation/pull/412
   foundation = dontCheck super.foundation;
