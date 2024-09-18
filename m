From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/36] pinocchio: set MPLCONFIGDIR in check
Date: Wed, 18 Sep 2024 08:12:01 +0000
Message-ID: <342751.patch.696bd353a6f6@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/696bd353a6f6aa5b4accd95bc8a04852bf5fe6e1
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix:

> Matplotlib created a temporary cache directory at
> /private/tmp/nix-build-pinocchio-3.2.0.drv-0/matplotlib-cgeg512t
> because the default path (/homeless-shelter/.matplotlib) is not a
> writable directory; it is highly recommended to set the MPLCONFIGDIR
> environment variable to a writable directory, in particular to speed
> up the import of Matplotlib and to better support multiprocessing.
---
 pkgs/development/libraries/pinocchio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
index e03ac9ee854d..33fb913ca9e9 100644
--- a/pkgs/development/libraries/pinocchio/default.nix
+++ b/pkgs/development/libraries/pinocchio/default.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # allow package:// uri use in examples
     export ROS_PACKAGE_PATH=${example-robot-data}/share
+
+    # silence matplotlib warning
+    export MPLCONFIGDIR=$(mktemp -d)
   '';
 
   # CMAKE_BUILD_TYPE defaults to Release in this package,
