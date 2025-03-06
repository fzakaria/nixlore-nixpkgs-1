From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] hydrus: disable tests on darwin
Date: Thu, 06 Mar 2025 09:41:50 +0000
Message-ID: <387547.patch.cb9fc3024535@nixpkgs.nixlore.dev>
In-Reply-To: <387547@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547/commits/cb9fc30245352e9a76b2e8057e06e251ea17cf49
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydrus/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix
index 344302aa70f2..2aa59e74eb9a 100644
--- a/pkgs/by-name/hy/hydrus/package.nix
+++ b/pkgs/by-name/hy/hydrus/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
   qt6,
@@ -142,6 +143,10 @@ python3Packages.buildPythonApplication rec {
     runHook postCheck
   '';
 
+  # Tests crash even with __darwinAllowLocalNetworking enabled
+  # hydrus.core.HydrusExceptions.DataMissing: That service was not found!
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   dontWrapQtApps = true;
   preFixup = ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
