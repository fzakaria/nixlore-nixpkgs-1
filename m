From: "Thomas Sanchez" <me@thomas-sanchez.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/stirling-pdf: fix hardening and allow LibreOffice to work
Date: Sun, 09 Feb 2025 15:37:00 +0000
Message-ID: <380655.patch.0f878072819e@nixpkgs.nixlore.dev>
In-Reply-To: <380655@nixpkgs.nixlore.dev>
References: <380655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655/commits/0f878072819e3653c44bee49ec1db6b5f49d0312
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/stirling-pdf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
index 726bdf01896c..e8352d177944 100644
--- a/nixos/modules/services/web-apps/stirling-pdf.nix
+++ b/nixos/modules/services/web-apps/stirling-pdf.nix
@@ -135,7 +135,7 @@ in
         RestrictRealtime = true;
         SystemCallArchitectures = "native";
         SystemCallFilter = [
-          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @clock @setuid @chown"
+          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid"
         ];
         UMask = "0077";
       };
