From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.slimit: drop
Date: Sat, 17 May 2025 12:58:58 +0000
Message-ID: <407942.patch.0b5b6315dda0@nixpkgs.nixlore.dev>
In-Reply-To: <407942@nixpkgs.nixlore.dev>
References: <407942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407942/commits/0b5b6315dda0544333ab69bc3b56a9382b5aca02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9997a44ddb1d2fa1425d5ec1e742044cbf3a19a5)
---
 .../python-modules/slimit/default.nix         | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/slimit/default.nix

diff --git a/pkgs/development/python-modules/slimit/default.nix b/pkgs/development/python-modules/slimit/default.nix
deleted file mode 100644
index 771fd05d8ceb..000000000000
--- a/pkgs/development/python-modules/slimit/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  ply,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "slimit";
-  version = "unstable-2018-08-08";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "rspivak";
-    repo = "slimit";
-    rev = "3533eba9ad5b39f3a015ae6269670022ab310847";
-    hash = "sha256-J+8RGENM/+eaTNvoC54XXPP+aWmazlssjnZAY88J/F0=";
-  };
-
-  propagatedBuildInputs = [ ply ];
-
-  pythonImportsCheck = [ "slimit" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = with lib; {
-    description = "SlimIt -  a JavaScript minifier/parser in Python";
-    mainProgram = "slimit";
-    homepage = "https://github.com/rspivak/slimit";
-    changelog = "https://github.com/rspivak/slimit/blob/${src.rev}/CHANGES";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7c85a209d8f2..53133cb072aa 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -709,6 +709,7 @@ mapAliases ({
   shouldbe = throw "shouldbe was removed, because it was disabled on all python version since 3.8 and last updated in 2019."; # added 2024-05-12
   sip_4 = sip4; # added 2024-01-07
   slackclient = slack-sdk; # added 2024-06-27
+  slimit = throw "slimit was removed, because it was an unused and broken leaf package last updated in 2018."; # added 2025-05-17
   ssh-mitm = throw "ssh-mitm was removed in favor of the top-level ssh-mitm"; # added 2023-05-09
   smart_open = smart-open; # added 2021-03-14
   smmap2 = throw "smmap2 has been deprecated, use smmap instead."; # added 2020-03-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index edb7b4e06ed4..5c2f9ce3350c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16054,8 +16054,6 @@ self: super: with self; {
 
   slicerator = callPackage ../development/python-modules/slicerator { };
 
-  slimit = callPackage ../development/python-modules/slimit { };
-
   slip10 = callPackage ../development/python-modules/slip10 { };
 
   slither-analyzer = callPackage ../development/python-modules/slither-analyzer { };
