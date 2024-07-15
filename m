From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildHomeAssistantComponent: catch invalid requirements
Date: Mon, 15 Jul 2024 21:57:19 +0000
Message-ID: <327487.patch.9f03c0e1906f@nixpkgs.nixlore.dev>
In-Reply-To: <327487@nixpkgs.nixlore.dev>
References: <327487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327487/commits/9f03c0e1906f698e04d35c5e5cc6a180ae49d6c3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catch, log and ignore requirement specifiers that cannot be parsed.
---
 .../build-custom-component/check_manifest.py         | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/check_manifest.py b/pkgs/servers/home-assistant/build-custom-component/check_manifest.py
index 463a7579763d..a8fd9505e52f 100644
--- a/pkgs/servers/home-assistant/build-custom-component/check_manifest.py
+++ b/pkgs/servers/home-assistant/build-custom-component/check_manifest.py
@@ -5,17 +5,21 @@ import os
 import sys
 
 import importlib_metadata
-from packaging.requirements import Requirement
+from packaging.requirements import InvalidRequirement, Requirement
 
 
-def error(msg: str) -> None:
+def error(msg: str, ret: bool = False) -> None:
     print(f"  - {msg}", file=sys.stderr)
-    return False
+    return ret
 
 
 def check_requirement(req: str):
     # https://packaging.pypa.io/en/stable/requirements.html
-    requirement = Requirement(req)
+    try:
+        requirement = Requirement(req)
+    except InvalidRequirement:
+        return error(f"{req} could not be parsed", ret=True)
+
     try:
         version = importlib_metadata.distribution(requirement.name).version
     except importlib_metadata.PackageNotFoundError:
