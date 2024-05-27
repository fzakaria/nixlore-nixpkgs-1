From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xrdp: allow to specify a listen string as port
Date: Mon, 27 May 2024 14:31:16 +0000
Message-ID: <315101.patch.9009f925da94@nixpkgs.nixlore.dev>
In-Reply-To: <315101@nixpkgs.nixlore.dev>
References: <315101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315101/commits/9009f925da945f081f1734568322d0ff162ea4bd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xrdp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index 884325d13159..c6e6522218d7 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -59,10 +59,10 @@ in
       };
 
       port = mkOption {
-        type = types.port;
-        default = 3389;
+        type = types.enum [ types.port types.str ];
+        default = "tcp://:3389";
         description = ''
-          Specifies on which port the xrdp daemon listens.
+          Specifies a port or a listen string on which the xrdp daemon should listen on.
         '';
       };
 
