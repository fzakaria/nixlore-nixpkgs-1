From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlalchemy_1_4: drop tag_build to fix version
Date: Mon, 15 Jan 2024 03:55:54 +0000
Message-ID: <281060.patch.424d85dbb80f@nixpkgs.nixlore.dev>
In-Reply-To: <281060@nixpkgs.nixlore.dev>
References: <281060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281060/commits/424d85dbb80facc18a70eae5b4070e20828c61de
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

copied from python3Packages.sqlalchemy

> https://hydra.nixos.org/build/246233876/nixlog/1
> sqlalchemy<1.5,>=1.3.0 not satisfied by version 1.4.51.dev0
---
 pkgs/development/python-modules/sqlalchemy/1_4.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sqlalchemy/1_4.nix b/pkgs/development/python-modules/sqlalchemy/1_4.nix
index 4deeb396bd0c..06ffcab2ae32 100644
--- a/pkgs/development/python-modules/sqlalchemy/1_4.nix
+++ b/pkgs/development/python-modules/sqlalchemy/1_4.nix
@@ -45,6 +45,10 @@ buildPythonPackage rec {
     hash = "sha256-KhLSKlQ4xfSh1nsAt+cRO+adh2aj/h/iqV6YmDbz39k=";
   };
 
+  postPatch = ''
+    sed -i '/tag_build = dev/d' setup.cfg
+  '';
+
   nativeBuildInputs = [
     setuptools
   ];
