From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/freetube: fix ocr
Date: Mon, 16 Sep 2024 19:49:02 +0000
Message-ID: <342383.patch.adff49b1780a@nixpkgs.nixlore.dev>
In-Reply-To: <342383@nixpkgs.nixlore.dev>
References: <342383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342383/commits/adff49b1780a18f111e89fef7648d73b554dd35e
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change text that is waited for on preferences page, as previous one
stopped being recognized by OCR on xorg after freetube update to 0.21.0
- increase timeout from 30 sec to 60 sec as OCR is sometimes slow
---
 nixos/tests/freetube.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/freetube.nix b/nixos/tests/freetube.nix
index 10f0773cb884..c0beeeaae61f 100644
--- a/nixos/tests/freetube.nix
+++ b/nixos/tests/freetube.nix
@@ -35,7 +35,7 @@ let
         machine.wait_for_text('Your Subscription list is currently empty')
         machine.screenshot("main.png")
         machine.send_key("ctrl-comma")
-        machine.wait_for_text('General Settings', timeout=30)
+        machine.wait_for_text('Data Settings', timeout=60)
         machine.screenshot("preferences.png")
       '';
     });
