From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dark-mode-notify: sync clang with swift itself
Date: Mon, 18 Mar 2024 10:47:32 +0000
Message-ID: <296878.patch.1f155ddb2843@nixpkgs.nixlore.dev>
In-Reply-To: <296878@nixpkgs.nixlore.dev>
References: <296878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296878/commits/1f155ddb2843611aebbf4db822205191583c2884
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the same stdenv and clang as part of it as Swift uses. Leverages
workaround from https://github.com/NixOS/nixpkgs/pull/296082 for
the issue https://github.com/NixOS/nixpkgs/issues/295322.
---
 pkgs/by-name/da/dark-mode-notify/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/dark-mode-notify/package.nix b/pkgs/by-name/da/dark-mode-notify/package.nix
index 777400e8057c..51ecb1d38397 100644
--- a/pkgs/by-name/da/dark-mode-notify/package.nix
+++ b/pkgs/by-name/da/dark-mode-notify/package.nix
@@ -3,10 +3,13 @@
 , stdenv
 , swift
 , swiftpm
+, swiftPackages
 , darwin
 }:
 
-stdenv.mkDerivation (final: {
+# Use the same stdenv, including clang, as Swift itself
+# Fixes build issues, see https://github.com/NixOS/nixpkgs/pull/296082 and https://github.com/NixOS/nixpkgs/issues/295322
+swiftPackages.stdenv.mkDerivation (final: {
   pname = "dark-mode-notify";
   version = "unstable-2022-07-18";
 
