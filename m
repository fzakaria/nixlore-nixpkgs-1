From: "Matt Bryant" <tehmatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] functiontrace-server: configure nix-updater
Date: Tue, 22 Apr 2025 08:23:07 +0000
Message-ID: <400775.patch.396c533de2ad@nixpkgs.nixlore.dev>
In-Reply-To: <400775@nixpkgs.nixlore.dev>
References: <400775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400775/commits/396c533de2ad7c09fdbeb616897a2bb2cf8061df
X-GitHub-Login: tehmatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/functiontrace-server/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fu/functiontrace-server/package.nix b/pkgs/by-name/fu/functiontrace-server/package.nix
index b406745ceb3c..3d56421e0c40 100644
--- a/pkgs/by-name/fu/functiontrace-server/package.nix
+++ b/pkgs/by-name/fu/functiontrace-server/package.nix
@@ -4,6 +4,7 @@
   fetchCrate,
   stdenv,
   darwin,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -22,6 +23,8 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.CoreFoundation
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Server for FunctionTrace, a graphical Python profiler";
     homepage = "https://functiontrace.com";
