From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/go-camo: fix shellcheck findings with enableStrictShellChecks enabled
Date: Fri, 18 Oct 2024 15:25:36 +0000
Message-ID: <349557.patch.db122798908d@nixpkgs.nixlore.dev>
In-Reply-To: <349557@nixpkgs.nixlore.dev>
References: <349557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349557/commits/db122798908d1a6d9adf210b9b3f5e4eb1cf014a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/go-camo.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/go-camo.nix b/nixos/modules/services/networking/go-camo.nix
index cb3b6eade464..adf80901cdc9 100644
--- a/nixos/modules/services/networking/go-camo.nix
+++ b/nixos/modules/services/networking/go-camo.nix
@@ -55,7 +55,8 @@ in
         GOCAMO_HMAC_FILE = "%d/hmac";
       };
       script = ''
-        export GOCAMO_HMAC=$(cat "$GOCAMO_HMAC_FILE")
+        GOCAMO_HMAC="$(cat "$GOCAMO_HMAC_FILE")"
+        export GOCAMO_HMAC
         exec ${lib.escapeShellArgs(lib.lists.remove "" ([ "${pkgs.go-camo}/bin/go-camo" cfg.listen cfg.sslListen cfg.sslKey cfg.sslCert ] ++ cfg.extraOptions))}
       '';
       serviceConfig = {
