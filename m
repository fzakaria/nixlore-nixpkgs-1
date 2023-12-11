From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/41] iso-image: allow passing on to next entry in EFI boot order
Date: Mon, 11 Dec 2023 15:09:27 +0000
Message-ID: <273567.patch.77c392f165bf@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/77c392f165bfba377bb7abc3d058220898b15fb8
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 7027cf7542d6..313b630d928d 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -489,6 +489,9 @@ let
       echo "If you see this message, your EFI system doesn't support this feature."
       echo ""
     }
+    menuentry 'Next EFI boot entry' {
+      exit
+    }
     menuentry 'Shutdown' --class shutdown {
       halt
     }
