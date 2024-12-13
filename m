From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: 2.3.1 -> 2.3.4
Date: Fri, 13 Dec 2024 13:53:12 +0000
Message-ID: <364927.patch.da08b71a8ba2@nixpkgs.nixlore.dev>
In-Reply-To: <364927@nixpkgs.nixlore.dev>
References: <364927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364927/commits/da08b71a8ba2e57657f6040d24771497d24641f2
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdroidserver/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index 473a1dd4cf32..d5216d9d0138 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -8,20 +8,17 @@
   installShellFiles,
 }:
 
-let
-  version = "2.3.1";
-in
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication rec {
   pname = "fdroidserver";
-  inherit version;
+  version = "2.3.4";
 
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "fdroidserver";
-    rev = version;
-    hash = "sha256-1jJwKvxm33Hge35dhqy5HgXzyokj8a2XhWvCmScj5bA=";
+    tag = version;
+    hash = "sha256-NsILbFirIFz2zZxTSRFV1D2WeMN2lsvAwsZy7ie5ZJE=";
   };
 
   pythonRelaxDeps = [
