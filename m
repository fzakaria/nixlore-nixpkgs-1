From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: add initrd-network-ssh nixos test to passthru.tests
Date: Fri, 15 Nov 2024 14:54:23 +0000
Message-ID: <356190.patch.fb523a2b1775@nixpkgs.nixlore.dev>
In-Reply-To: <356190@nixpkgs.nixlore.dev>
References: <356190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356190/commits/fb523a2b1775cebe0f762186d7bcdd6e9d7d83e1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssh updates can break the sshd in initrd, as proven by the update to
9.8p1 (ref #323796). The corresponding test is not a channel blocker,
but should at least be looked at by maintainers updating openssh.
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
