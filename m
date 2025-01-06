From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebird_4: fix strictDeps build
Date: Mon, 06 Jan 2025 14:43:28 +0000
Message-ID: <371462.patch.120a97ab2e98@nixpkgs.nixlore.dev>
In-Reply-To: <371462@nixpkgs.nixlore.dev>
References: <371462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371462/commits/120a97ab2e98f16dca9eca4dfa827d9b91af06ac
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/firebird/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
index 7e7387819ab0..101f0ff6f20a 100644
--- a/pkgs/servers/firebird/default.nix
+++ b/pkgs/servers/firebird/default.nix
@@ -79,7 +79,8 @@ let base = {
       sha256 = "sha256-hddW/cozboGw693q4k5f4+x9ccQFWFytXPUaBVkFnL4=";
     };
 
-    buildInputs = base.buildInputs ++ [ zlib unzip libtommath libtomcrypt ];
+    nativeBuildInputs = base.nativeBuildInputs ++ [ unzip ];
+    buildInputs = base.buildInputs ++ [ zlib libtommath libtomcrypt ];
   });
 
   firebird = firebird_4;
