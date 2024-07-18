From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] turbo: pin `darwin.apple_sdk` in expression
Date: Thu, 18 Jul 2024 23:56:39 +0000
Message-ID: <328295.patch.f9ff8c2304b0@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295/commits/f9ff8c2304b05667893bb7defe4dbf14862a1c6a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/turbo/default.nix | 8 +++-----
 pkgs/top-level/all-packages.nix   | 4 +---
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
index ca499d635360..952bf661f735 100644
--- a/pkgs/tools/misc/turbo/default.nix
+++ b/pkgs/tools/misc/turbo/default.nix
@@ -11,9 +11,7 @@
 , testers
 , turbo
 , nix-update-script
-, IOKit
-, CoreServices
-, CoreFoundation
+, darwin
 , capnproto
 }:
 rustPlatform.buildRustPackage rec{
@@ -47,11 +45,11 @@ rustPlatform.buildRustPackage rec{
     openssl
     fontconfig
     rust-jemalloc-sys
-  ] ++ lib.optionals stdenv.isDarwin [
+  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk_11_0.frameworks; [
       IOKit
       CoreServices
       CoreFoundation
-  ];
+  ]);
 
   # Browser tests time out with chromium and google-chrome
   doCheck = false;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a87b68828c0..748f310a0e32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13597,9 +13597,7 @@ with pkgs;
 
   turbo = callPackage ../tools/misc/turbo/wrapper.nix { };
 
-  turbo-unwrapped = callPackage ../tools/misc/turbo {
-    inherit (darwin.apple_sdk_11_0.frameworks) IOKit CoreServices CoreFoundation;
-  };
+  turbo-unwrapped = callPackage ../tools/misc/turbo { };
 
   turses = callPackage ../applications/networking/instant-messengers/turses { };
 
