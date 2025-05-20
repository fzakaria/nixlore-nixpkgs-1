From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arp-scan-rs: mark as broken on darwin
Date: Tue, 20 May 2025 06:41:38 +0000
Message-ID: <408969.patch.df6ad0fcb0fb@nixpkgs.nixlore.dev>
In-Reply-To: <408969@nixpkgs.nixlore.dev>
References: <408969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408969/commits/df6ad0fcb0fb1f56a1af83cdb10e9b2cae7e4b74
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 183015d5fa06cc9fbacf05739ac7bf55dc6753fd)
---
 pkgs/by-name/ar/arp-scan-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ar/arp-scan-rs/package.nix b/pkgs/by-name/ar/arp-scan-rs/package.nix
index 946d12ae0189..adaa18ee35e6 100644
--- a/pkgs/by-name/ar/arp-scan-rs/package.nix
+++ b/pkgs/by-name/ar/arp-scan-rs/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   gitUpdater,
   rustPlatform,
@@ -18,6 +19,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   useFetchCargoVendor = true;
+
   cargoHash = "sha256-lPE/mx4LzSOG1YjGol1f77oox4voZzp9RqrKYZAMoX0=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -43,5 +45,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "arp-scan";
+    broken = stdenv.isDarwin;
   };
 }
