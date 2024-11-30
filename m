From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: add initrd-network-ssh nixos test to passthru.tests
Date: Sat, 30 Nov 2024 17:34:52 +0000
Message-ID: <360498.patch.51ab980e0a18@nixpkgs.nixlore.dev>
In-Reply-To: <360498@nixpkgs.nixlore.dev>
References: <360498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360498/commits/51ab980e0a1878ec2a40929840b5a0b441bac35e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssh updates can break the sshd in initrd, as proven by the update to
9.8p1 (ref #323796). The corresponding test is not a channel blocker,
but should at least be looked at by maintainers updating openssh.

(cherry picked from commit 1fdd4348e4660d8d04ac16f5e53a5372c8989964)
---
 pkgs/tools/networking/openssh/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 16e487e346a1..674fb5f8c238 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -189,6 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       borgbackup-integration = nixosTests.borgbackup;
       nixosTest = nixosTests.openssh;
+      initrd-network-openssh = nixosTests.initrd-network-ssh;
       openssh = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
         pname = previousAttrs.pname + "-test";
         doCheck = true;
