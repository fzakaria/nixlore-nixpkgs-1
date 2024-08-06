From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeipa: fix build failure
Date: Tue, 06 Aug 2024 19:05:18 +0000
Message-ID: <332796.patch.963a7c664079@nixpkgs.nixlore.dev>
In-Reply-To: <332796@nixpkgs.nixlore.dev>
References: <332796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332796/commits/963a7c66407934688965f4915179ef308be580dc
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/freeipa/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
index 27c17ea793e6..f0256b55c8cb 100644
--- a/pkgs/os-specific/linux/freeipa/default.nix
+++ b/pkgs/os-specific/linux/freeipa/default.nix
@@ -39,6 +39,7 @@ let
   pathsPy = ./paths.py;
 
   pythonInputs = with python3.pkgs; [
+    distutils
     six
     python-ldap
     dnspython
