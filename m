From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: No allowImportFromDerivation in linuxManualConfig
Date: Tue, 09 Apr 2024 10:10:59 +0000
Message-ID: <302802.patch.3857c48e5ae9@nixpkgs.nixlore.dev>
In-Reply-To: <302802@nixpkgs.nixlore.dev>
References: <302802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302802/commits/3857c48e5ae98e92721fb089ce19ae849cf1ba78
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need for allowImportFromDerivation if configfile is from a
path. An explanation of this option is added instead.
---
 doc/packages/linux.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 4c3b2a3b132a..a0f10cf9d741 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -56,7 +56,6 @@ An example of this is building a kernel for use in a VM or micro VM. You can use
   configfile = ./path_to_config_file;
   linux = pkgs.linuxManualConfig {
     inherit version src configfile;
-    allowImportFromDerivation = true;
   };
 }
 ```
@@ -74,11 +73,12 @@ If necessary, the version string can be slightly modified to explicitly mark it
   configfile = ./path_to_config_file;
   linux = pkgs.linuxManualConfig {
     inherit version modDirVersion src configfile;
-    allowImportFromDerivation = true;
   };
 }
 ```
 
+If `configfile` is a derivation instead of a path, pass `allowImportFromDerivation = true;` to linuxManualConfig to allow reading the config file to detect options from it.
+
 :::
 
 Additional attributes can be used with `linuxManualConfig` for further customisation. You're encouraged to read [the `pkgs.linuxManualConfig` source code](https://github.com/NixOS/nixpkgs/blob/d77bda728d5041c1294a68fb25c79e2d161f62b9/pkgs/os-specific/linux/kernel/manual-config.nix) to understand how to use them.
