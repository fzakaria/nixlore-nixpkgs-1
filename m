From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.systemd: use libredirect.hook
Date: Thu, 27 Feb 2025 18:25:23 +0000
Message-ID: <385612.patch.25725c82a183@nixpkgs.nixlore.dev>
In-Reply-To: <385612@nixpkgs.nixlore.dev>
References: <385612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385612/commits/25725c82a18347049facd62e5af3b6cadc91ba66
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/systemd/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/systemd/default.nix b/pkgs/development/python-modules/systemd/default.nix
index ebf70c9946cb..72fe6ed5cd2b 100644
--- a/pkgs/development/python-modules/systemd/default.nix
+++ b/pkgs/development/python-modules/systemd/default.nix
@@ -25,12 +25,14 @@ buildPythonPackage rec {
 
   buildInputs = [ systemd ];
 
-  nativeCheckInputs = [ pytest ];
+  nativeCheckInputs = [
+    libredirect.hook
+    pytest
+  ];
 
   checkPhase = ''
     echo "12345678901234567890123456789012" > machine-id
     export NIX_REDIRECTS=/etc/machine-id=$(realpath machine-id) \
-    LD_PRELOAD=${libredirect}/lib/libredirect.so
 
     # Those tests assume /etc/machine-id to be available
     # But our redirection technique does not work apparently
