From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deno: fetch submodules in updater script
Date: Tue, 24 Jun 2025 10:24:02 +0000
Message-ID: <419511.patch.366b94f6121a@nixpkgs.nixlore.dev>
In-Reply-To: <419511@nixpkgs.nixlore.dev>
References: <419511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419511/commits/366b94f6121a64c2b5da2bf7c77c06c6a69974ac
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/update/src.ts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deno/update/src.ts b/pkgs/by-name/de/deno/update/src.ts
index 77266e55964b..11c215b44645 100644
--- a/pkgs/by-name/de/deno/update/src.ts
+++ b/pkgs/by-name/de/deno/update/src.ts
@@ -16,7 +16,7 @@ interface Replacer {
 const log = logger("src");
 
 const prefetchHash = (nixpkgs: string, version: string) =>
-  run("nurl", ["https://github.com/denoland/deno", version, "-H", "-n", nixpkgs]);
+  run("nurl", ["https://github.com/denoland/deno", version, "-H", "-n", nixpkgs, "-S"]);
 const prefetchCargoHash = (nixpkgs: string) =>
   run(
     "nurl",
