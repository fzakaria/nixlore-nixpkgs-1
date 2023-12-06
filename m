From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.exrex: add dontWrapPythonPrograms
Date: Wed, 06 Dec 2023 07:37:32 +0000
Message-ID: <272421.patch.879a2948a418@nixpkgs.nixlore.dev>
In-Reply-To: <272421@nixpkgs.nixlore.dev>
References: <272421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272421/commits/879a2948a418a7a307ad59e8fa9a378c71baf2f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #271896
---
 pkgs/development/python-modules/exrex/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/exrex/default.nix b/pkgs/development/python-modules/exrex/default.nix
index acfd3fde2515..fd7982ee778c 100644
--- a/pkgs/development/python-modules/exrex/default.nix
+++ b/pkgs/development/python-modules/exrex/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  dontWrapPythonPrograms = true;
+
   # Projec thas no released tests
   doCheck = false;
 
