From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] zig: mark broken on > 4k page size non-darwin systems
Date: Thu, 20 Feb 2025 21:05:14 +0000
Message-ID: <383756.patch.e227f24b17fc@nixpkgs.nixlore.dev>
In-Reply-To: <383756@nixpkgs.nixlore.dev>
References: <383756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383756/commits/e227f24b17fc747f684bec5a6200f38d7fbbb83d
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index 84f83b5aa709..7ab3de03e7d1 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -167,6 +167,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    # Versions older than 0.14 do not have a runtime page size feature.
+    broken =
+      lib.versionOlder finalAttrs.version "0.14"
+      && stdenv.hostPlatform.pageSize.min > 4096
+      && !stdenv.hostPlatform.isDarwin;
     description = "General-purpose programming language and toolchain for maintaining robust, optimal, and reusable software";
     homepage = "https://ziglang.org/";
     changelog = "https://ziglang.org/download/${finalAttrs.version}/release-notes.html";
