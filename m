From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/96] python313Packages.rflink: fix compat with async-timeout
Date: Wed, 05 Feb 2025 19:51:47 +0000
Message-ID: <379685.patch.12cefdea09ab@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/12cefdea09ab09a1e74590be060412abd292fb74
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rflink/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rflink/default.nix b/pkgs/development/python-modules/rflink/default.nix
index 9a99a22adaa8..a71ab45cabed 100644
--- a/pkgs/development/python-modules/rflink/default.nix
+++ b/pkgs/development/python-modules/rflink/default.nix
@@ -38,6 +38,10 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace setup.py \
       --replace "version=version_from_git()" "version='${version}'"
+
+    substituteInPlace rflinkproxy/__main__.py --replace-fail \
+      "with async_timeout.timeout(CONNECTION_TIMEOUT):" \
+      "async with async_timeout.timeout(CONNECTION_TIMEOUT):"
   '';
 
   pythonImportsCheck = [ "rflink.protocol" ];
