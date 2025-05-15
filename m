From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] fix: prune etags in registry.json (since deno.lock v5?)
Date: Thu, 15 May 2025 19:12:26 +0000
Message-ID: <407434.patch.0a4b629ce671@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/0a4b629ce671b8464b209cc74dbf48cfe918f524
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetch-deno-deps/prune-registries.ts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/prune-registries.ts b/pkgs/build-support/deno/fetch-deno-deps/prune-registries.ts
index 02de848e71b0..0a8b12d0a4a9 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/prune-registries.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/prune-registries.ts
@@ -81,6 +81,7 @@ export type PathsByRegistry = {
 
 export type RegistryJson = {
   "dist-tags": any;
+  "_deno.etag": string;
   versions: { [version: string]: any };
   name: string;
 };
@@ -224,6 +225,7 @@ export function pruneRegistryJson(
 
   const newRegistryJson: RegistryJson = {
     ...registryJson,
+    "_deno.etag": "",
     "dist-tags": {},
     versions: {},
   };
