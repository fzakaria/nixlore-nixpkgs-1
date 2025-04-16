From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rq: fix failing tests
Date: Wed, 16 Apr 2025 05:20:30 +0000
Message-ID: <399071.patch.7360962d5b93@nixpkgs.nixlore.dev>
In-Reply-To: <399071@nixpkgs.nixlore.dev>
References: <399071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399071/commits/7360962d5b9361e5be020554cb4898b0662523da
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rq/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index a01dc958d179..a992a7675237 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -46,6 +46,10 @@ buildPythonPackage rec {
     sentry-sdk
   ];
 
+  preCheck = ''
+    export PATH=$out/bin:$PATH
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   disabledTests = [
