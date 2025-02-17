From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bilibili-api-python: add updateScript
Date: Mon, 17 Feb 2025 02:16:50 +0000
Message-ID: <382721.patch.f99b1ff6299d@nixpkgs.nixlore.dev>
In-Reply-To: <382721@nixpkgs.nixlore.dev>
References: <382721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382721/commits/f99b1ff6299d08a8d211e4beb4c8a5ead4993e2a
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/bilibili-api-python/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/bilibili-api-python/default.nix b/pkgs/development/python-modules/bilibili-api-python/default.nix
index bf6e411467aa..439d3c095ab2 100644
--- a/pkgs/development/python-modules/bilibili-api-python/default.nix
+++ b/pkgs/development/python-modules/bilibili-api-python/default.nix
@@ -20,6 +20,7 @@
   setuptools-scm,
   tqdm,
   yarl,
+  nix-update-script,
 }:
 buildPythonPackage rec {
   pname = "bilibili-api-python";
@@ -67,6 +68,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "bilibili_api" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/Nemo2011/bilibili-api/releases/tag/${version}";
     description = "Python module providing convenient integration for various Bilibili API along with some additional common features";
