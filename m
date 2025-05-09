From: "Kristian Krsnik" <git@krsnik.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ssort: disable for >=3.13
Date: Fri, 09 May 2025 15:25:06 +0000
Message-ID: <405620.patch.fc25909448c5@nixpkgs.nixlore.dev>
In-Reply-To: <405620@nixpkgs.nixlore.dev>
References: <405620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405620/commits/fc25909448c5263415afbf524e3c84e6321b8b26
X-GitHub-Login: Krsnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ssort sorts python source code and because python3.13 has introduced new
builtin functions it cannot reliably do that.
---
 pkgs/development/python-modules/ssort/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
index 64cb1078da40..8adf9975b180 100644
--- a/pkgs/development/python-modules/ssort/default.nix
+++ b/pkgs/development/python-modules/ssort/default.nix
@@ -6,8 +6,8 @@
   pathspec,
   pytestCheckHook,
   pyyaml,
+  pythonAtLeast,
 }:
-
 buildPythonPackage rec {
   pname = "ssort";
   version = "0.14.0";
@@ -20,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-TINktjuTdyRYkqIs3Jyv6vobSBqV1iPoHrG36sBHah8=";
   };
 
+  disabled = pythonAtLeast "3.13"; # Python 3.13 has introduced new builtin functions. ssort 0.14 does not know how to correctly sort python>=3.13 source code.
+
   build-system = [ setuptools ];
 
   dependencies = [ pathspec ];
