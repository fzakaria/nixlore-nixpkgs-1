From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] treefmt: add longDescription linking to Nixpkgs Manual
Date: Mon, 19 May 2025 21:32:12 +0000
Message-ID: <408871.patch.eb0d5ac1b408@nixpkgs.nixlore.dev>
In-Reply-To: <408871@nixpkgs.nixlore.dev>
References: <408871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408871/commits/eb0d5ac1b40852f8f4b3e4a4bb8b24bcdacc5fae
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link to the treefmt section of the Nixpkgs Manual in the `treefmt`
package's long description.

Additionally, link to treefmt-nix.
---
 pkgs/by-name/tr/treefmt/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/tr/treefmt/package.nix b/pkgs/by-name/tr/treefmt/package.nix
index ab9c136ac434..0c0151b4a7b7 100644
--- a/pkgs/by-name/tr/treefmt/package.nix
+++ b/pkgs/by-name/tr/treefmt/package.nix
@@ -46,6 +46,19 @@ buildGoModule rec {
 
   meta = {
     description = "one CLI to format the code tree";
+    longDescription = ''
+      [treefmt](${meta.homepage}) streamlines the process of applying formatters
+      to your project, making it a breeze with just one command line.
+
+      The `treefmt` package provides functions for configuring treefmt using
+      the module system, which are documented in the [treefmt section] of the
+      Nixpkgs Manual.
+
+      Alternatively, treefmt can be configured using [treefmt-nix].
+
+      [treefmt section]: https://nixos.org/manual/nixpkgs/unstable#treefmt
+      [treefmt-nix]: https://github.com/numtide/treefmt-nix
+    '';
     homepage = "https://github.com/numtide/treefmt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
