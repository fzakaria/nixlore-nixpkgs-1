From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rq: remove unneeded PATH export
Date: Fri, 25 Apr 2025 07:13:23 +0000
Message-ID: <401660.patch.8ade728ee9a1@nixpkgs.nixlore.dev>
In-Reply-To: <401660@nixpkgs.nixlore.dev>
References: <401660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401660/commits/8ade728ee9a10ebe32670ed337ac4167e4305601
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rq/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index a0f150e473f0..18aa20f64cf6 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -49,10 +49,6 @@ buildPythonPackage rec {
   ];
   versionCheckProgramArg = "--version";
 
-  preCheck = ''
-    export PATH=$out/bin:$PATH
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
