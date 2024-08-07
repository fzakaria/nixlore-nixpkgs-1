From: "Wolf Mermelstein" <wolfmermelstein@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mailsy: init at 5.0.0
Date: Wed, 07 Aug 2024 00:58:12 +0000
Message-ID: <332859.patch.53798727067f@nixpkgs.nixlore.dev>
In-Reply-To: <332859@nixpkgs.nixlore.dev>
References: <332859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332859/commits/53798727067f1c9025d00be4813aabff6645a540
X-GitHub-Login: 404Wolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailsy/fix-file-lookup.patch | 22 --------------------
 pkgs/by-name/ma/mailsy/package.nix           | 16 ++++++++------
 2 files changed, 10 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/ma/mailsy/fix-file-lookup.patch

diff --git a/pkgs/by-name/ma/mailsy/fix-file-lookup.patch b/pkgs/by-name/ma/mailsy/fix-file-lookup.patch
deleted file mode 100644
index 916c11c0be59..000000000000
--- a/pkgs/by-name/ma/mailsy/fix-file-lookup.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- $src/utils/index.js	2024-08-06 19:13:25.329421171 -0400
-+++ $src/utils/index.js	2024-08-06 19:14:10.896022059 -0400
-@@ -10,7 +10,7 @@
- 
- const dirname = path.dirname(fileURLToPath(import.meta.url));
- 
--const adapter = new JSONFile(path.join(dirname, "../data/account.json"));
-+const adapter = new JSONFile(path.join(process.cwd(), "account.json"));
- 
- const db = new Low(adapter);
- 
-@@ -142,7 +142,7 @@
-     });
- 
-     // delete the account.json file
--    await fs.unlink(path.join(dirname, "../data/account.json"));
-+    await fs.unlink(path.join(process.cwd(), "account.json"));
- 
-     // stop the spinner
-     spinner.stop();
-
-
diff --git a/pkgs/by-name/ma/mailsy/package.nix b/pkgs/by-name/ma/mailsy/package.nix
index b662a9bb28b8..7bda524ab227 100644
--- a/pkgs/by-name/ma/mailsy/package.nix
+++ b/pkgs/by-name/ma/mailsy/package.nix
@@ -1,7 +1,7 @@
 {
+  lib,
   buildNpmPackage,
   fetchFromGitHub,
-  lib,
 }:
 buildNpmPackage rec {
   pname = "mailsy";
@@ -16,17 +16,21 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-ljmqNmLvRHPdsKyOdDfECBXHTIExM6nPZF45lqV+pDM=";
 
-  npmFlags = ["--legacy-peer-deps"];
+  npmFlags = [ "--legacy-peer-deps" ];
 
   dontNpmBuild = true;
 
-  patches = [./fix-file-lookup.patch];
+  postPatch = ''
+    substituteInPlace utils/index.js \
+    --replace-fail 'dirname, "../data/account.json"' 'process.cwd(), "account.json"' \
+    --replace-fail 'dirname, "../data/email.html"' 'process.cwd(), "email.html"'
+  '';
 
-  meta = with lib; {
+  meta = {
     description = "Quickly generate a disposable email straight from terminal";
     mainProgram = "mailsy";
     homepage = "https://fig.io/manual/mailsy";
-    license = licenses.mit;
-    maintainers = [maintainers._404wolf];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers._404wolf ];
   };
 }
