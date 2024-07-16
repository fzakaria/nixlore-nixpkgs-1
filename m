From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] nixos/tools: allow existance of conf and hwConf when applying template
Date: Tue, 16 Jul 2024 20:50:20 +0000
Message-ID: <327740.patch.2a7cf467769f@nixpkgs.nixlore.dev>
In-Reply-To: <327740@nixpkgs.nixlore.dev>
References: <327740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327740/commits/2a7cf467769f3c9ab33fad917fde04a46c3da866
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also: split template applying from the main check
of existence of configuration.nix
---
 .../installer/tools/nixos-generate-config.pl  | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 4e1a2e18d3ad..c9d0e54e8e72 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -793,6 +793,19 @@ EOF
         write_file($fn, <<EOF);
 @configuration@
 EOF
+        print STDERR "For more hardware-specific settings, see https://github.com/NixOS/nixos-hardware.\n"
+    } else {
+        print STDERR "warning: not overwriting existing $fn\n";
+    }
+
+    opendir(my $dH, $outDir);
+    my @outDirContents = grep {
+        $_ ne "configuration.nix"
+        && $_ ne "hardware-configuration.nix"
+    } readdir($dH);
+    closedir($dH);
+
+    if ($force || length(scalar @outDirContents) == 0) {
         # Apply template
         my $unstableRevision = "";
         my $stableRevision = "";
@@ -828,12 +841,8 @@ EOF
                 write_file($targetPath, $templateContent);
             }
         }
-        print STDERR "For more hardware-specific settings, see https://github.com/NixOS/nixos-hardware.\n"
-    } else {
-        print STDERR "warning: not overwriting existing $fn\n";
-        if ($templateDir ne "") {
-            print STDERR "warning: template files were not applied\n  if you want to apply template, consider using --dir and copy template files over manually.\n";
-        }
+    } elsif ($templateDir ne "") {
+        print STDERR "warning: template files were not applied\n  if you want to apply template, consider using --dir and copy template files over manually.\n";
     }
 }
 
