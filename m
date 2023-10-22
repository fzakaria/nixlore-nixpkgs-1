From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.python-myq: unpin poetry-core
Date: Sun, 22 Oct 2023 18:38:27 +0000
Message-ID: <262787.patch.aeaca6de5c1b@nixpkgs.nixlore.dev>
In-Reply-To: <262787@nixpkgs.nixlore.dev>
References: <262787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262787/commits/aeaca6de5c1bb7d21fc058718dcfb1b1e2405285
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-myq/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-myq/default.nix b/pkgs/development/python-modules/python-myq/default.nix
index f596828e6f9f..88248abde3a3 100644
--- a/pkgs/development/python-modules/python-myq/default.nix
+++ b/pkgs/development/python-modules/python-myq/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-kW03swRXZdkh45I/up/FIxv0WGBRqTlDt1X71Ow/hrg=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "poetry-core==1.6.1" "poetry-core"
+  '';
+
   nativeBuildInputs = [
     poetry-core
   ];
