From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] music-assistant: check dependency versions in provider updater
Date: Tue, 17 Dec 2024 16:15:55 +0000
Message-ID: <365934.patch.bfcb50f53f6e@nixpkgs.nixlore.dev>
In-Reply-To: <365934@nixpkgs.nixlore.dev>
References: <365934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365934/commits/bfcb50f53f6e7f0f43ec5b38c5f59405413a88b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a33a17e7134bdca85c6aa844a0697f48aa79476f)
---
 .../mu/music-assistant/update-providers.py    | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index e8da90ee3f9f..461360fb8054 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -48,6 +48,7 @@ ROOT: Final = (
     .strip()
 )
 
+PACKAGE_SET = "music-assistant.python.pkgs"
 PACKAGE_MAP = {
     "git+https://github.com/MarvinSchenkel/pytube.git": "pytube",
 }
@@ -163,6 +164,11 @@ def resolve_package_attribute(package: str) -> str:
     return matches.pop()
 
 
+async def get_package_version(package: str) -> str:
+    version = cast(str, await Nix.eval(f"{PACKAGE_SET}.{package}.version"))
+    return version
+
+
 @dataclass
 class Provider:
     domain: str
@@ -176,7 +182,8 @@ class Provider:
         return hash(self.domain)
 
 
-def resolve_providers(manifests) -> Set:
+async def resolve_providers(manifests) -> Set:
+    errors = []
     providers = set()
     for manifest in manifests:
         provider = Provider(manifest.domain)
@@ -184,15 +191,26 @@ def resolve_providers(manifests) -> Set:
             # allow substituting requirement specifications that packaging cannot parse
             if requirement in PACKAGE_MAP:
                 requirement = PACKAGE_MAP[requirement]
+
             requirement = Requirement(requirement)
             try:
-                provider.available.append(resolve_package_attribute(requirement.name))
+                attr = resolve_package_attribute(requirement.name)
+                provider.available.append(attr)
             except TooManyMatches as ex:
                 print(ex, file=sys.stderr)
                 provider.missing.append(requirement.name)
+                continue
             except NoMatch:
                 provider.missing.append(requirement.name)
+                continue
+
+            version = await get_package_version(attr)
+            if version not in requirement.specifier:
+                errors.append(f"{requirement} not satisifed by version {version}")
         providers.add(provider)
+    if errors:
+        print("\n - ", end="")
+        print("\n - ".join(errors))
     return providers
 
 
