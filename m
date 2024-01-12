From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.plugwise: relax setuptools
Date: Fri, 12 Jan 2024 23:23:25 +0000
Message-ID: <280612.patch.a798df571d0b@nixpkgs.nixlore.dev>
In-Reply-To: <280612@nixpkgs.nixlore.dev>
References: <280612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280612/commits/a798df571d0b1904d53e1883a8851a87317512b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plugwise/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/plugwise/default.nix b/pkgs/development/python-modules/plugwise/default.nix
index e6ef993bbd8e..5707f88cf69d 100644
--- a/pkgs/development/python-modules/plugwise/default.nix
+++ b/pkgs/development/python-modules/plugwise/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace "setuptools~=68.0" "setuptools" \
       --replace "wheel~=0.40.0" "wheel"
   '';
 
