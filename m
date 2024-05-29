From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/test/kea: set subnet id
Date: Wed, 29 May 2024 23:38:35 +0000
Message-ID: <315743.patch.cecc91b1b4c4@nixpkgs.nixlore.dev>
In-Reply-To: <315743@nixpkgs.nixlore.dev>
References: <315743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315743/commits/cecc91b1b4c468d286ad15ba0dea4cf55412a27c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They have become mandatory as of Kea 2.6.0.
---
 nixos/tests/kea.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/kea.nix b/nixos/tests/kea.nix
index 98a8e93a0760..653e280ec8b7 100644
--- a/nixos/tests/kea.nix
+++ b/nixos/tests/kea.nix
@@ -57,6 +57,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...}: {
           };
 
           subnet4 = [ {
+            id = 1;
             subnet = "10.0.0.0/29";
             pools = [ {
               pool = "10.0.0.3 - 10.0.0.3";
