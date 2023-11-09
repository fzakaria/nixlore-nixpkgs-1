From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iso-image: allow passing on to next entry in EFI boot order
Date: Thu, 09 Nov 2023 14:58:04 +0000
Message-ID: <266474.patch.2f764a57a153@nixpkgs.nixlore.dev>
In-Reply-To: <266474@nixpkgs.nixlore.dev>
References: <266474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266474/commits/2f764a57a15363ea30c80a3aee5c89fb15d8d05f
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 0b5135c088ea..f7b94c39d1dd 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -264,6 +264,9 @@ let
       # Allows rebooting into firmware setup interface
       "efifwsetup"
 
+      # Provides `exit`, for passing on to the next thing in the EFI boot order
+      "minicmd"
+
       # EFI Graphics Output Protocol
       "efi_gop"
 
@@ -426,6 +429,9 @@ let
       echo "If you see this message, your EFI system doesn't support this feature."
       echo ""
     }
+    menuentry 'Next EFI boot entry' {
+      exit
+    }
     menuentry 'Shutdown' --class shutdown {
       halt
     }
