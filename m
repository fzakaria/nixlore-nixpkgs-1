From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] limine: link nixosTests.limine to passthru.tests
Date: Wed, 12 Mar 2025 16:08:17 +0000
Message-ID: <389272.patch.55e2cc5e7542@nixpkgs.nixlore.dev>
In-Reply-To: <389272@nixpkgs.nixlore.dev>
References: <389272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389272/commits/55e2cc5e7542166e73dd85442a0a09e078f01ca4
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #386368.
---
 pkgs/by-name/li/limine/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 6fdce0219ac0..964fc3ee4cbf 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -5,6 +5,7 @@
   llvmPackages,
   mtools,
   nasm,
+  nixosTests,
   # The following options map to configure flags.
   enableAll ? false,
   buildCDs ? false,
@@ -89,6 +90,8 @@ stdenv.mkDerivation {
     "man"
   ];
 
+  passthru.tests = nixosTests.limine;
+
   meta = {
     homepage = "https://limine-bootloader.org/";
     changelog = "https://raw.githubusercontent.com/limine-bootloader/limine/refs/tags/v${version}/ChangeLog";
