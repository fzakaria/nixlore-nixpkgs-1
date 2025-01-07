From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tabby: fix invalid mkRemovedOptionModule import
Date: Tue, 07 Jan 2025 10:11:12 +0000
Message-ID: <371747.patch.3244da6d1320@nixpkgs.nixlore.dev>
In-Reply-To: <371747@nixpkgs.nixlore.dev>
References: <371747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371747/commits/3244da6d13200f7a9bfbf744f9139dcfdc41994e
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tabby.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
index 169d058d59b7..653bc9879288 100644
--- a/nixos/modules/services/misc/tabby.nix
+++ b/nixos/modules/services/misc/tabby.nix
@@ -16,7 +16,8 @@ in
 {
   imports = [
     (mkRemovedOptionModule [
-      "settings"
+      "services"
+      "tabby"
       "indexInterval"
     ] "These options are now managed within the tabby WebGUI")
   ];
