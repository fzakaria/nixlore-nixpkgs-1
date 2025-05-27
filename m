From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geany-with-vte: add note about inheriting meta
Date: Tue, 27 May 2025 04:14:07 +0000
Message-ID: <411290.patch.923766c6d748@nixpkgs.nixlore.dev>
In-Reply-To: <411290@nixpkgs.nixlore.dev>
References: <411290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411290/commits/923766c6d7487133a601353089042d39ef644895
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a2049762f2c0fea4067a019178d030b3113b3d1b)
---
 pkgs/applications/editors/geany/with-vte.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/geany/with-vte.nix b/pkgs/applications/editors/geany/with-vte.nix
index 30a7862e5c66..c2c9cf8b39af 100644
--- a/pkgs/applications/editors/geany/with-vte.nix
+++ b/pkgs/applications/editors/geany/with-vte.nix
@@ -25,6 +25,8 @@ symlinkJoin {
   '';
 
   meta = {
+    # can't just "inherit (geany) meta;" because:
+    # error: derivation '/nix/store/...-geany-with-vte-2.0.drv' does not have wanted outputs 'man'
     inherit (geany.meta)
       description
       longDescription
