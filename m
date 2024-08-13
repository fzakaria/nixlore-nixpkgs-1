From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] hide grub by default to prevent flicker on boot
Date: Tue, 13 Aug 2024 06:39:12 +0000
Message-ID: <334319.patch.2e4f5e94dd8d@nixpkgs.nixlore.dev>
In-Reply-To: <334319@nixpkgs.nixlore.dev>
References: <334319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334319/commits/2e4f5e94dd8dc70a802209d0770ad6995678609e
X-GitHub-Login: dowdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/iso.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/packages/iso.nix b/packages/iso.nix
index 134f79f90cfa..e493409c1213 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -5,6 +5,9 @@ let
       boot = {
         loader = {
           timeout = lib.mkForce 1;
+          grub = {
+            timeoutStyle = "countdown";
+          };
         };
       };
       environment = {
