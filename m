From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/matrix-alertmanager: set NODE_ENV to production
Date: Fri, 07 Mar 2025 19:40:22 +0000
Message-ID: <388000.patch.95fa8bfc7023@nixpkgs.nixlore.dev>
In-Reply-To: <388000@nixpkgs.nixlore.dev>
References: <388000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388000/commits/95fa8bfc7023b0e578be0fbede96d9eff85c7970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/matrix-alertmanager.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
index a00f808d0b66..89ff4dfb2324 100644
--- a/nixos/modules/services/matrix/matrix-alertmanager.nix
+++ b/nixos/modules/services/matrix/matrix-alertmanager.nix
@@ -112,6 +112,7 @@ in
         MATRIX_ROOMS = concatenatedRooms;
         MATRIX_USER = cfg.matrixUser;
         MENTION_ROOM = if cfg.mention then "1" else "0";
+        NODE_ENV = "production";
       };
 
       script = ''
