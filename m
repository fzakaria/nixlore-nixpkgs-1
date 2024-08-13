From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] overrideSDK: handle propagated lists of inputs
Date: Tue, 13 Aug 2024 16:03:30 +0000
Message-ID: <334423.patch.1c407d20c6c4@nixpkgs.nixlore.dev>
In-Reply-To: <334423@nixpkgs.nixlore.dev>
References: <334423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334423/commits/1c407d20c6c4522b1d78e31842e9628e448bf0ed
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improves `overrideSDK` compatibility with https://github.com/oxalica/rust-overlay.

(cherry picked from commit 4392e5a53cba868164811553e63a9fd30ec656b7)
---
 pkgs/stdenv/darwin/override-sdk.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
index 02d3cd4fb747..d24c118cc668 100644
--- a/pkgs/stdenv/darwin/override-sdk.nix
+++ b/pkgs/stdenv/darwin/override-sdk.nix
@@ -287,6 +287,7 @@ let
 
         replacements = lib.pipe propagatedInputs [
           (lib.filter (pkg: pkg != null))
+          lib.flatten
           (map (dep: {
             name = builtins.unsafeDiscardStringContext dep;
             value = getReplacement newPackages dep;
@@ -311,6 +312,7 @@ let
     let
       mapPackageDeps = lib.flip lib.pipe [
         (lib.filter (pkg: pkg != null))
+        lib.flatten
         (map (pkg: {
           key = builtins.unsafeDiscardStringContext pkg;
           package = pkg;
