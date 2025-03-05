From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catcli: 0.9.6 -> 1.0
Date: Wed, 05 Mar 2025 12:42:52 +0000
Message-ID: <387284.patch.39a5f8d724f3@nixpkgs.nixlore.dev>
In-Reply-To: <387284@nixpkgs.nixlore.dev>
References: <387284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387284/commits/39a5f8d724f34971c15c668fd6cf660a84286f7b
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/catcli/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/catcli/default.nix b/pkgs/tools/filesystems/catcli/default.nix
index c953e880cd01..2e330b671508 100644
--- a/pkgs/tools/filesystems/catcli/default.nix
+++ b/pkgs/tools/filesystems/catcli/default.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "catcli";
-  version = "0.9.6";
+  version = "1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "deadc0de6";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-+/kd7oPT6msojPj25bzG9HwVqPj47gIUg9LngbDc3y8=";
+    hash = "sha256-dAt9NysH3q5YC+vO9XTnapBxFZmC4vWwJ8SxT9CzCQE=";
   };
 
   postPatch = "patchShebangs . ";
@@ -24,6 +24,8 @@ python3.pkgs.buildPythonApplication rec {
     fusepy
     pyfzf
     types-docopt
+    cmd2
+    natsort
   ];
 
   nativeCheckInputs = with python3.pkgs; [
