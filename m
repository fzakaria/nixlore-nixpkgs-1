From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netbird-ui: fix meta.mainProgram
Date: Mon, 27 Jan 2025 08:47:53 +0000
Message-ID: <377248.patch.053ca4580a33@nixpkgs.nixlore.dev>
In-Reply-To: <377248@nixpkgs.nixlore.dev>
References: <377248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377248/commits/053ca4580a33090ccda4c4090ab0b3c1b4a086ba
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netbird/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
index 37d867e827d4..9d74328236db 100644
--- a/pkgs/tools/networking/netbird/default.nix
+++ b/pkgs/tools/networking/netbird/default.nix
@@ -125,6 +125,6 @@ buildGoModule rec {
       vrifox
       saturn745
     ];
-    mainProgram = "netbird";
+    mainProgram = if ui then "netbird-ui" else "netbird";
   };
 }
