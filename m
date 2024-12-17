From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] music-assistant: check dependency versions in provider updater
Date: Tue, 17 Dec 2024 01:27:19 +0000
Message-ID: <365751.patch.a33a17e7134b@nixpkgs.nixlore.dev>
In-Reply-To: <365751@nixpkgs.nixlore.dev>
References: <365751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365751/commits/a33a17e7134bdca85c6aa844a0697f48aa79476f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mu/music-assistant/update-providers.py    | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index c633dd8bb711..d794719fea3c 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -49,6 +49,7 @@ ROOT: Final = (
     .strip()
 )
 
+PACKAGE_SET = "music-assistant.python.pkgs"
 PACKAGE_MAP = {
     "git+https://github.com/MarvinSchenkel/pytube.git": "pytube",
 }
@@ -167,6 +168,11 @@ def resolve_package_attribute(package: str) -> str:
     return matches.pop()
 
 
+async def get_package_version(package: str) -> str:
+    version = cast(str, await Nix.eval(f"{PACKAGE_SET}.{package}.version"))
+    return version
+
+
 @dataclass
 class Provider:
     domain: str
@@ -180,7 +186,8 @@ class Provider:
         return hash(self.domain)
 
 
-def resolve_providers(manifests) -> Set:
+async def resolve_providers(manifests) -> Set:
+    errors = []
     providers = set()
     for manifest in manifests:
         provider = Provider(manifest.domain)
@@ -188,15 +195,26 @@ def resolve_providers(manifests) -> Set:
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
 
 
