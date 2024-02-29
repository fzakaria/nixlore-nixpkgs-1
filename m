From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pytestCheckHook: ignore warnings by default
Date: Thu, 29 Feb 2024 15:54:06 +0000
Message-ID: <292350.patch.0da237c00935@nixpkgs.nixlore.dev>
In-Reply-To: <292350@nixpkgs.nixlore.dev>
References: <292350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292350/commits/0da237c00935d9c47e57eb638daf590ea410b72f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/pytest-check-hook.sh            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 0f708f888292..0d1cd56e8c2d 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -33,6 +33,10 @@ function pytestCheckPhase() {
 
     # Compose arguments
     args=" -m pytest"
+    if [ -n "$dontIgnoreWarnings-}" ]; then
+      args+=" -W ignore::DeprecationWarning -W ignore::FutureWarning -W ignore::UserWarning"
+    fi
+
     if [ -n "$disabledTests" ]; then
         disabledTestsString=$(_pytestComputeDisabledTestsString "${disabledTests[@]}")
       args+=" -k \""$disabledTestsString"\""
