From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.pgsanity: fix build
Date: Thu, 03 Oct 2024 01:21:16 +0000
Message-ID: <346040.patch.45f4ada9dffd@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/45f4ada9dffd221e817c80ec61ec6ffd184b1c23
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are located in test/, make unittest pick them up.
---
 pkgs/development/python-modules/pgsanity/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
index 7f1c482977a3..df957c92c686 100644
--- a/pkgs/development/python-modules/pgsanity/default.nix
+++ b/pkgs/development/python-modules/pgsanity/default.nix
@@ -20,6 +20,9 @@ buildPythonPackage rec {
     unittestCheckHook
     postgresql
   ];
+
+  unittestFlagsArray = [ "test" ];
+
   propagatedBuildInputs = [ postgresql ];
 
   meta = with lib; {
