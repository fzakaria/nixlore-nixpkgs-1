From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendrop: use writableTmpDirAsHomeHook
Date: Tue, 15 Apr 2025 16:16:25 +0000
Message-ID: <398901.patch.adc1fb799ef5@nixpkgs.nixlore.dev>
In-Reply-To: <398901@nixpkgs.nixlore.dev>
References: <398901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398901/commits/adc1fb799ef58b9308c3030cc7cdaba717ded845
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/opendrop/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/opendrop/default.nix b/pkgs/tools/networking/opendrop/default.nix
index 704ee944b685..04c93dd1827d 100644
--- a/pkgs/tools/networking/opendrop/default.nix
+++ b/pkgs/tools/networking/opendrop/default.nix
@@ -10,6 +10,7 @@
   setuptools,
   zeroconf,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
   openssl,
 }:
 
@@ -48,10 +49,7 @@ buildPythonApplication rec {
     pytestCheckHook
   ];
 
-  preCheck = ''
-    # Solves PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   meta = with lib; {
     description = "Open Apple AirDrop implementation written in Python";
