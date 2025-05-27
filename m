From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geany-with-vte: add note about inheriting meta
Date: Tue, 27 May 2025 03:48:44 +0000
Message-ID: <411285.patch.a2049762f2c0@nixpkgs.nixlore.dev>
In-Reply-To: <411285@nixpkgs.nixlore.dev>
References: <411285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411285/commits/a2049762f2c0fea4067a019178d030b3113b3d1b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
