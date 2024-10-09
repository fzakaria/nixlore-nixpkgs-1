From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wakapi: set StateDirectory
Date: Wed, 09 Oct 2024 06:56:59 +0000
Message-ID: <347431.patch.90f457d197ae@nixpkgs.nixlore.dev>
In-Reply-To: <347431@nixpkgs.nixlore.dev>
References: <347431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347431/commits/90f457d197aef5ffcc80fedbd57585f6c088e1df
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #347393
---
 nixos/modules/services/web-apps/wakapi.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/wakapi.nix b/nixos/modules/services/web-apps/wakapi.nix
index 2dbfb6d9b3d5..a38df9c8878a 100644
--- a/nixos/modules/services/web-apps/wakapi.nix
+++ b/nixos/modules/services/web-apps/wakapi.nix
@@ -112,6 +112,7 @@ in
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
+        StateDirectory = "wakapi";
         StateDirectoryMode = "0700";
         Restart = "always";
       };
