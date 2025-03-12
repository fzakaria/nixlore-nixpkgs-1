From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.keepassxc: enable dconf
Date: Wed, 12 Mar 2025 17:29:57 +0000
Message-ID: <389288.patch.e91a6f4594d1@nixpkgs.nixlore.dev>
In-Reply-To: <389288@nixpkgs.nixlore.dev>
References: <389288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389288/commits/e91a6f4594d13abb104f3b3e8c92c9d51f310559
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keepass tries to commit data to the service ca.desrt.dconf, which
leads to many warnings in the test log if dconf is not enabled.
---
 nixos/tests/keepassxc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/keepassxc.nix b/nixos/tests/keepassxc.nix
index 1cdbdb445c3d..ae5ff332750f 100644
--- a/nixos/tests/keepassxc.nix
+++ b/nixos/tests/keepassxc.nix
@@ -17,6 +17,7 @@
       ];
 
       services.xserver.enable = true;
+      programs.dconf.enable = true;
 
       # for better OCR
       environment.etc."icewm/prefoverride".text = ''
