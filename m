From: "tu-maurice" <valentin.gehrke@zom.bi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-later: Add missing dependency distutils
Date: Mon, 02 Sep 2024 19:34:47 +0000
Message-ID: <339085.patch.eea460ca2791@nixpkgs.nixlore.dev>
In-Reply-To: <339085@nixpkgs.nixlore.dev>
References: <339085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339085/commits/eea460ca27911bb986ef40f41c95bfbdc2d3fd07
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ansiblelater.logger imports strtobool from distutils.util
---
 pkgs/tools/admin/ansible/later.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/ansible/later.nix b/pkgs/tools/admin/ansible/later.nix
index 62230f4c1187..dadd182d8ce2 100644
--- a/pkgs/tools/admin/ansible/later.nix
+++ b/pkgs/tools/admin/ansible/later.nix
@@ -57,6 +57,7 @@ python3.pkgs.buildPythonApplication rec {
     toolz
     unidiff
     yamllint
+    distutils
   ];
 
   nativeCheckInputs = with python3.pkgs; [
