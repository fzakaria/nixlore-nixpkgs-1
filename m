From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.astropy: fix tests in darwin sandbox
Date: Fri, 20 Dec 2024 09:47:53 +0000
Message-ID: <366757.patch.bba74a96d1d8@nixpkgs.nixlore.dev>
In-Reply-To: <366757@nixpkgs.nixlore.dev>
References: <366757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366757/commits/bba74a96d1d8edc18737d21a1052af69faf98e67
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__darwinAllowLocalNetworking = true; is required
---
 pkgs/development/python-modules/astropy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index ef024251b855..4f5586f9aa21 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -130,6 +130,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "astropy" ];
 
+  __darwinAllowLocalNetworking = true;
+
   # Not running it inside the build directory. See:
   # https://github.com/astropy/astropy/issues/15316#issuecomment-1722190547
   preCheck = ''
