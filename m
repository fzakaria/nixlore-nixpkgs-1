From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-25.05] nixosTests.keepassxc: enable dconf
Date: Sun, 08 Jun 2025 09:05:50 +0000
Message-ID: <414956.patch.dbe4ed865c18@nixpkgs.nixlore.dev>
In-Reply-To: <414956@nixpkgs.nixlore.dev>
References: <414956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414956/commits/dbe4ed865c18a3b3ec67dc7660471568c2b91e21
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of https://github.com/NixOS/nixpkgs/pull/389288
to `release-25.05`.

simply doing a
cherry-pick of e91a6f4594d13abb104f3b3e8c92c9d51f310559
not possible due to conflicts
---
 nixos/tests/keepassxc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/keepassxc.nix b/nixos/tests/keepassxc.nix
index c2d68e29b798..aff1790f6eac 100644
--- a/nixos/tests/keepassxc.nix
+++ b/nixos/tests/keepassxc.nix
@@ -18,6 +18,7 @@ import ./make-test-python.nix (
         ];
 
         services.xserver.enable = true;
+        programs.dconf.enable = true;
 
         # for better OCR
         environment.etc."icewm/prefoverride".text = ''
