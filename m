From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python312Packages.dvc: add webdav
Date: Tue, 04 Mar 2025 07:54:23 +0000
Message-ID: <386940.patch.8fa00eedbc16@nixpkgs.nixlore.dev>
In-Reply-To: <386940@nixpkgs.nixlore.dev>
References: <386940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386940/commits/8fa00eedbc163ccdceb99ff9209ae8962e50d7de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dvc/default.nix b/pkgs/development/python-modules/dvc/default.nix
index d2ff207e6af1..842a9253ae6c 100644
--- a/pkgs/development/python-modules/dvc/default.nix
+++ b/pkgs/development/python-modules/dvc/default.nix
@@ -17,6 +17,7 @@
   dvc-ssh,
   dvc-studio-client,
   dvc-task,
+  dvc-webdav,
   fetchFromGitHub,
   flatten-dict,
   flufl-lock,
@@ -138,6 +139,7 @@ buildPythonPackage rec {
     s3 = [ dvc-s3 ];
     ssh = [ dvc-ssh ];
     ssh_gssapi = [ dvc-ssh ] ++ dvc-ssh.optional-dependencies.gssapi;
+    webdav = [ dvc-webdav ];
   };
 
   # Tests require access to real cloud services
