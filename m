From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/syncthing: missing `--fail` to `curl`
Date: Mon, 17 Mar 2025 19:55:47 +0000
Message-ID: <390742.patch.f9d58804bba3@nixpkgs.nixlore.dev>
In-Reply-To: <390742@nixpkgs.nixlore.dev>
References: <390742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390742/commits/f9d58804bba321585d47b7c89938761bad946882
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 49ab48e3a15d..91aa7f59cf96 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -62,7 +62,7 @@ let
                 >"$RUNTIME_DIRECTORY/api_key"
         do sleep 1; done
         (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
-        ${pkgs.curl}/bin/curl -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
+        ${pkgs.curl}/bin/curl --fail -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
             --retry 1000 --retry-delay 1 --retry-all-errors \
             "$@"
     }
