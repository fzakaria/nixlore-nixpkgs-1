From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedistar: useFetchCargoVendor
Date: Mon, 10 Mar 2025 15:34:54 +0000
Message-ID: <388720.patch.27439e495ef3@nixpkgs.nixlore.dev>
In-Reply-To: <388720@nixpkgs.nixlore.dev>
References: <388720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388720/commits/27439e495ef3700c08e1f4748ed6d4cccd157f2d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval broken because of deprecated usage.
---
 pkgs/by-name/fe/fedistar/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
index 232179d39e57..3c8195edf345 100644
--- a/pkgs/by-name/fe/fedistar/package.nix
+++ b/pkgs/by-name/fe/fedistar/package.nix
@@ -62,7 +62,9 @@ rustPlatform.buildRustPackage {
     ;
   sourceRoot = "${src.name}/src-tauri";
 
-  cargoHash = "sha256-gn92yrz/6/WNBGVGXXSskSqty3qP+atzu1LB8P882KA=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-u7AHf7TJzWsnynfcvtKaxSZJKeFFmQ1nJZNWUQ8wnWc=";
+
   postPatch = ''
     substituteInPlace ./tauri.conf.json \
       --replace-fail '"frontendDist": "../out",' '"frontendDist": "${fedistar-frontend}",' \
