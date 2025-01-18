From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: fix ps failure on darwin
Date: Sat, 18 Jan 2025 23:42:41 +0000
Message-ID: <374907.patch.39cb21369268@nixpkgs.nixlore.dev>
In-Reply-To: <374907@nixpkgs.nixlore.dev>
References: <374907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374907/commits/39cb213692682009205a2c186e6594261fce0905
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would always report an error exit code on darwin with `ps: time: requires entitlement`.
Fixed by changing to a simpler output format that doesn't use time.
---
 pkgs/development/tools/build-managers/gradle/update-deps.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
index 8dc36c3bd7b4..0df8635f7a7a 100644
--- a/pkgs/development/tools/build-managers/gradle/update-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/update-deps.nix
@@ -120,7 +120,7 @@ lib.makeOverridable (
       MITM_CACHE_PID="$!"
       # wait for mitm-cache to fully start
       for i in {0..20}; do
-        ps -p "$MITM_CACHE_PID" >/dev/null || (echo "Failed to start mitm-cache" && exit 1)
+        ps -p "$MITM_CACHE_PID" -o comm= >/dev/null || (echo "Failed to start mitm-cache" && exit 1)
         curl -so/dev/null "$MITM_CACHE_ADDRESS" && break
         [[ "$i" -eq 20 ]] && (echo "Failed to start mitm-cache" && exit 1)
         sleep 0.5
