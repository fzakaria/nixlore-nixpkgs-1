From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] justbuild: add update script
Date: Mon, 14 Oct 2024 13:59:59 +0000
Message-ID: <348537.patch.f63798517992@nixpkgs.nixlore.dev>
In-Reply-To: <348537@nixpkgs.nixlore.dev>
References: <348537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348537/commits/f637985179927b159964510ddf3ddb833356f4be
X-GitHub-Login: yuanwang-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/justbuild/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index d80cff4e7800..437d264560cc 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -24,6 +24,7 @@
   curl,
   libarchive,
 
+  nix-update-script,
   testers,
   justbuild,
 }:
@@ -171,6 +172,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
+    updateScript = nix-update-script { };
     tests.version = testers.testVersion {
       package = justbuild;
       command = "just version";
