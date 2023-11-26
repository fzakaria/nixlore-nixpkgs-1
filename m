From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pipBuildHook: check PEP517 build dependencies
Date: Sun, 26 Nov 2023 13:32:18 +0000
Message-ID: <270139.patch.67807693fe26@nixpkgs.nixlore.dev>
In-Reply-To: <270139@nixpkgs.nixlore.dev>
References: <270139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270139/commits/67807693fe2664f35d2b33951676a69cab647416
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/hooks/pip-build-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
index 9de4c7d1dd0d..b58a3e3d9f1a 100644
--- a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
@@ -16,6 +16,7 @@ pipBuildPhase() {
        --no-clean \
        --no-build-isolation \
        --wheel-dir dist \
+       --check-build-dependencies \
        $pipBuildFlags .
     echo "Finished creating a wheel..."
 
