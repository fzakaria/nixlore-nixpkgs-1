From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] komac: add version check
Date: Tue, 15 Oct 2024 20:27:28 +0000
Message-ID: <348876.patch.91abcc044641@nixpkgs.nixlore.dev>
In-Reply-To: <348876@nixpkgs.nixlore.dev>
References: <348876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348876/commits/91abcc044641b7aa3616a9ec9beddb59040ba395
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komac/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
index 9af2040d63b5..44b490516d2c 100644
--- a/pkgs/by-name/ko/komac/package.nix
+++ b/pkgs/by-name/ko/komac/package.nix
@@ -10,6 +10,7 @@
   komac,
   dbus,
   zstd,
+  versionCheckHook,
 }:
 
 let
@@ -47,6 +48,10 @@ rustPlatform.buildRustPackage {
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/komac";
+
   passthru.tests.version = testers.testVersion {
     inherit version;
 
