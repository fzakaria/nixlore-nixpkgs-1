From: "Nathan Jaremko" <nathan.jaremko@getcensus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make gradle update script runnable on macos
Date: Wed, 15 Jan 2025 14:40:28 +0000
Message-ID: <374074.patch.c5c7595dc93d@nixpkgs.nixlore.dev>
In-Reply-To: <374074@nixpkgs.nixlore.dev>
References: <374074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374074/commits/c5c7595dc93db1440cb10e09f9f8362338faa2d0
X-GitHub-Login: njaremko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/update-deps.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
index 8dc36c3bd7b4..2e03f70df70c 100644
--- a/pkgs/development/tools/build-managers/gradle/update-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/update-deps.nix
@@ -120,7 +120,7 @@ lib.makeOverridable (
       MITM_CACHE_PID="$!"
       # wait for mitm-cache to fully start
       for i in {0..20}; do
-        ps -p "$MITM_CACHE_PID" >/dev/null || (echo "Failed to start mitm-cache" && exit 1)
+        kill -0 "$MITM_CACHE_PID" 2>/dev/null || (echo "Failed to start mitm-cache" && exit 1)
         curl -so/dev/null "$MITM_CACHE_ADDRESS" && break
         [[ "$i" -eq 20 ]] && (echo "Failed to start mitm-cache" && exit 1)
         sleep 0.5
