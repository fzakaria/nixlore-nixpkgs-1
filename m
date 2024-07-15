From: "Montmorency" <lamberh@tcd.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trying libiconv add library for with-utf8 packages on darwin.
Date: Mon, 15 Jul 2024 15:25:06 +0000
Message-ID: <327399.patch.fdca3bbe5c87@nixpkgs.nixlore.dev>
In-Reply-To: <327399@nixpkgs.nixlore.dev>
References: <327399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327399/commits/fdca3bbe5c87333eba3ec88e20d74ed636562509
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 16e5d2613fb2..a01b7e3ffe24 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -79,6 +79,10 @@ self: super: ({
 
   proteaaudio = addExtraLibrary darwin.apple_sdk.frameworks.AudioToolbox super.proteaaudio;
 
+  with-utf8 = addExtraLibrary pkgs.libiconv super.with-utf8;
+
+  with-utf8_1_1_0_0 = addExtraLibrary pkgs.libiconv super.with-utf8_1_1_0_0;
+
   # the system-fileio tests use canonicalizePath, which fails in the sandbox
   system-fileio = dontCheck super.system-fileio;
 
@@ -406,6 +410,8 @@ self: super: ({
 
 } // lib.optionalAttrs pkgs.stdenv.isx86_64 {  # x86_64-darwin
 
+
+
   # tests appear to be failing to link or something:
   # https://hydra.nixos.org/build/174540882/nixlog/9
   regex-rure = dontCheck super.regex-rure;
