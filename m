From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smbclient-ng: relax rich
Date: Thu, 24 Apr 2025 09:19:43 +0000
Message-ID: <401363.patch.4322dfdbac97@nixpkgs.nixlore.dev>
In-Reply-To: <401363@nixpkgs.nixlore.dev>
References: <401363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401363/commits/4322dfdbac97abd48a4d9f7ad033cd58dbdafb24
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smbclient-ng/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sm/smbclient-ng/package.nix b/pkgs/by-name/sm/smbclient-ng/package.nix
index 75446d790a61..eb79e6f28a16 100644
--- a/pkgs/by-name/sm/smbclient-ng/package.nix
+++ b/pkgs/by-name/sm/smbclient-ng/package.nix
@@ -19,6 +19,7 @@ python3.pkgs.buildPythonApplication rec {
   pythonRelaxDeps = [
     "impacket"
     "pefile"
+    "rich"
   ];
 
   build-system = with python3.pkgs; [ poetry-core ];
@@ -30,6 +31,9 @@ python3.pkgs.buildPythonApplication rec {
     rich
   ];
 
+  # Project has no unit tests
+  doCheck = false;
+
   pythonImportsCheck = [ "smbclientng" ];
 
   meta = {
