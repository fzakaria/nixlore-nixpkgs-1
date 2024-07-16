From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] nixos/tools: add --show-templates parameter in nixos-generate-config
Date: Tue, 16 Jul 2024 20:50:19 +0000
Message-ID: <327740.patch.1d68ab7d0e1d@nixpkgs.nixlore.dev>
In-Reply-To: <327740@nixpkgs.nixlore.dev>
References: <327740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327740/commits/1d68ab7d0e1d3160dbdad7634d9069d68ad54789
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/tools/nixos-generate-config.pl  | 68 ++++++++++++++++---
 1 file changed, 60 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 987e6bf1ea5e..4e1a2e18d3ad 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -36,6 +36,7 @@ my $rootDir = ""; # = /
 my $force = 0;
 my $noFilesystems = 0;
 my $showHardwareConfig = 0;
+my $showTemplates = 0;
 my $configTemplate = "none";
 
 for (my $n = 0; $n < scalar @ARGV; $n++) {
@@ -65,6 +66,9 @@ for (my $n = 0; $n < scalar @ARGV; $n++) {
     elsif ($arg eq "--show-hardware-config") {
         $showHardwareConfig = 1;
     }
+    elsif ($arg eq "--show-templates") {
+        $showTemplates = 1;
+    }
     elsif ($arg eq "--template") {
         $n++;
         die "$0: '$arg' requires an argument\n" unless defined $ARGV[$n];
@@ -76,18 +80,66 @@ for (my $n = 0; $n < scalar @ARGV; $n++) {
 }
 
 
-# Resolve template aliases
+# Resolves template aliases
 # alias is <templateName>.alias containing only the template name
-my $i = 0;
-while (-f "@templateDir@/$configTemplate.alias") {
-    if ($i > 10) {
-        die "Too many template aliases, possible loop detected";
+sub resolveTemplateAlias {
+    my $alias = shift;
+    my $i = 0;
+    while (-f "@templateDir@/$alias.alias") {
+        if ($i > 10) {
+            die "Too many template aliases, possible loop detected";
+        }
+        $alias = read_file("@templateDir@/$alias.alias");
+        chomp $alias;
+        $i++;
+    }
+    return $alias;
+}
+
+if ($showTemplates) {
+    my $templateDir = "@templateDir@";
+    my @templates = `find $templateDir -mindepth 1 -maxdepth 1 -type d | xargs -n 1 basename`;
+    my @aliasFiles = `find $templateDir -mindepth 1 -maxdepth 1 -name "*.alias" -type f`;
+
+    my %aliases = ();
+    foreach my $aliasFile (@aliasFiles) {
+        chomp $aliasFile;
+        my $dst = read_file("$aliasFile");
+        $aliasFile =~ s/\.alias$//;
+        my $src = basename($aliasFile);
+        chomp $dst;
+        chomp $src;
+        if (exists $aliases{$dst}) {
+            push @{$aliases{$dst}}, $src;
+        } else {
+            $aliases{$dst} = [$src];
+        }
+    }
+
+    print STDERR "Available templates:\n";
+    sub printTemplate {
+        my $template = shift;
+        my $depth = shift;
+
+        if ($depth > 10) {
+            die "Too many template aliases, possible loop detected";
+        }
+        my $indent = "  " x $depth;
+
+        print STDOUT "$indent- $template\n";
+        foreach my $alias (@{$aliases{$template}}) {
+            printTemplate($alias, $depth + 1);
+        }
+    }
+    foreach my $template (@templates) {
+        chomp $template;
+        printTemplate($template, 0);
     }
-    $configTemplate = read_file("@templateDir@/$configTemplate.alias");
-    chomp $configTemplate;
-    $i++;
+    exit 0;
 }
 
+$configTemplate = resolveTemplateAlias($configTemplate);
+
 my $templateDir = "";
 
 if (-d "@templateDir@/$configTemplate") {
