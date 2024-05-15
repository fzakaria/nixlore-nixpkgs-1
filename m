From: "MinerSebas" <scherthan_sebastian@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart: Fix nixosTest in passthru
Date: Wed, 15 May 2024 15:08:37 +0000
Message-ID: <311972.patch.e0dcf2a849f4@nixpkgs.nixlore.dev>
In-Reply-To: <311972@nixpkgs.nixlore.dev>
References: <311972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311972/commits/e0dcf2a849f4e8ef7bf55d27656efcbc121a7091
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/stalwart/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/stalwart/default.nix b/pkgs/servers/mail/stalwart/default.nix
index be0d9109fa75..e36dc2037c6f 100644
--- a/pkgs/servers/mail/stalwart/default.nix
+++ b/pkgs/servers/mail/stalwart/default.nix
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage {
 
   passthru = {
     update-script = nix-update-script { };
-    stalwart-mail = nixosTests.stalwart-mail;
+    tests.stalwart-mail = nixosTests.stalwart-mail;
   };
 
   meta = with lib; {
