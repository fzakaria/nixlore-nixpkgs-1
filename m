From: "Joscha Feth" <joscha@feth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: make update script independent from CWD
Date: Wed, 31 Jul 2024 15:32:50 +0000
Message-ID: <331324.patch.28fca3be54d9@nixpkgs.nixlore.dev>
In-Reply-To: <331324@nixpkgs.nixlore.dev>
References: <331324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331324/commits/28fca3be54d94c92be291983e91969a5c7e2bd40
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/deno/update/update.ts | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/deno/update/update.ts b/pkgs/development/web/deno/update/update.ts
index 27e1d86ee861..e815b434278d 100755
--- a/pkgs/development/web/deno/update/update.ts
+++ b/pkgs/development/web/deno/update/update.ts
@@ -2,17 +2,20 @@
 /*
 #!nix-shell -i "deno run --allow-net --allow-run --allow-read --allow-write" -p deno git nix-prefetch
 */
+import { findUp } from "https://deno.land/x/easy_std@v0.4.6/src/path.ts";
+import { resolve, dirname, fromFileUrl } from "https://deno.land/std@0.224.0/path/mod.ts";
 import { getExistingVersion, getLatestVersion, logger } from "./common.ts";
 import { Architecture, updateLibrustyV8 } from "./librusty_v8.ts";
 import { updateSrc } from "./src.ts";
 
+
+const __dirname = dirname(fromFileUrl(import.meta.url))
 const log = logger("update");
-// TODO: Getting current file position to more-safely point to nixpkgs root
-const nixpkgs = Deno.cwd();
+const nixpkgs = resolve(await findUp('.git', __dirname), '..');
 // TODO: Read values from default.nix
 const owner = "denoland";
 const repo = "deno";
-const denoDir = `${nixpkgs}/pkgs/development/web/${repo}`;
+const denoDir = resolve(__dirname, '..');
 const src = `${denoDir}/default.nix`;
 const librusty_v8 = `${denoDir}/librusty_v8.nix`;
 const architectures: Architecture[] = [
