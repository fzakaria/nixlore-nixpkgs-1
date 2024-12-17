From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] music-assistant: autoformat provider file
Date: Tue, 17 Dec 2024 16:15:54 +0000
Message-ID: <365934.patch.23c843971133@nixpkgs.nixlore.dev>
In-Reply-To: <365934@nixpkgs.nixlore.dev>
References: <365934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365934/commits/23c84397113356e42ba7f3aadf8e8cc52dfa0bed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6fdae75a38e0b9161203a72f934efb1622dfc0f8)
---
 .../mu/music-assistant/update-providers.py        | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index cb2683120b14..e8da90ee3f9f 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ jinja2 mashumaro orjson aiofiles packaging ])" -p pyright ruff isort
+#!nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ jinja2 mashumaro orjson aiofiles packaging ])" -p pyright ruff isort nixfmt-rfc-style
 import asyncio
 import json
 import os.path
@@ -196,18 +196,21 @@ def resolve_providers(manifests) -> Set:
     return providers
 
 
-def render(version: str, providers: Set):
-    path = os.path.join(ROOT, "pkgs/by-name/mu/music-assistant/providers.nix")
+def render(outpath: str, version: str, providers: Set):
     env = Environment()
     template = env.from_string(TEMPLATE)
-    template.stream(version=version, providers=providers).dump(path)
+    template.stream(version=version, providers=providers).dump(outpath)
 
 
 async def main():
     version: str = cast(str, await Nix.eval("music-assistant.version"))
     manifests = await get_provider_manifests(version)
-    providers = resolve_providers(manifests)
-    render(version, providers)
+    providers = await resolve_providers(manifests)
+
+    outpath = os.path.join(ROOT, "pkgs/by-name/mu/music-assistant/providers.nix")
+    render(outpath, version, providers)
+
+    run_sync(["nixfmt", outpath])
 
 
 if __name__ == "__main__":
