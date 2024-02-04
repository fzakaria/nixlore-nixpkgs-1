From: "Jack Wilsdon" <jack.wilsdon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/switch-to-configuration: correctly handle template instances with '.' in name
Date: Sun, 04 Feb 2024 02:57:48 +0000
Message-ID: <286202.patch.cccd3c092427@nixpkgs.nixlore.dev>
In-Reply-To: <286202@nixpkgs.nixlore.dev>
References: <286202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286202/commits/cccd3c092427272de438105e0e4251a7c99e3a79
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/activation/switch-to-configuration.pl  | 6 +++---
 nixos/tests/switch-test.nix                               | 8 ++++++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 4beca4f0a42a..05ec443a33e4 100755
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -579,7 +579,7 @@ while (my ($unit, $state) = each(%{$active_cur})) {
     my $new_base_unit_file = $new_unit_file;
 
     # Detect template instances.
-    if (!-e $cur_unit_file && !-e $new_unit_file && $unit =~ /^(.*)@[^\.]*\.(.*)$/msx) {
+    if (!-e $cur_unit_file && !-e $new_unit_file && $unit =~ /^(.*)@.*\.(.*)$/msx) {
       $base_unit = "$1\@.$2";
       $cur_base_unit_file = "/etc/systemd/system/$base_unit";
       $new_base_unit_file = "$toplevel/etc/systemd/system/$base_unit";
@@ -762,7 +762,7 @@ if ($action eq "dry-activate") {
         my $new_base_unit_file = $new_unit_file;
 
         # Detect template instances.
-        if (!-e $new_unit_file && $unit =~ /^(.*)@[^\.]*\.(.*)$/msx) {
+        if (!-e $new_unit_file && $unit =~ /^(.*)@.*\.(.*)$/msx) {
           $base_unit = "$1\@.$2";
           $new_base_unit_file = "$toplevel/etc/systemd/system/$base_unit";
         }
@@ -835,7 +835,7 @@ foreach (split(/\n/msx, read_file($restart_by_activation_file, err_mode => "quie
     my $new_base_unit_file = $new_unit_file;
 
     # Detect template instances.
-    if (!-e $new_unit_file && $unit =~ /^(.*)@[^\.]*\.(.*)$/msx) {
+    if (!-e $new_unit_file && $unit =~ /^(.*)@.*\.(.*)$/msx) {
       $base_unit = "$1\@.$2";
       $new_base_unit_file = "$toplevel/etc/systemd/system/$base_unit";
     }
diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index e00c22b81682..a59b0ce1e7b6 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -336,6 +336,10 @@ in {
             wantedBy = [ "multi-user.target" ];
             overrideStrategy = "asDropin";
           };
+          systemd.services."instantiated@three.with.dot" = {
+            wantedBy = [ "multi-user.target" ];
+            overrideStrategy = "asDropin";
+          };
         };
 
         unitWithTemplateModified.configuration = {
@@ -954,11 +958,11 @@ in {
         # Ensure templated units are restarted when the base unit changes
         switch_to_specialisation("${machine}", "unitWithTemplate")
         out = switch_to_specialisation("${machine}", "unitWithTemplateModified")
-        assert_contains(out, "stopping the following units: instantiated@one.service, instantiated@two.service\n")
+        assert_contains(out, "stopping the following units: instantiated@one.service, instantiated@three.with.dot.service, instantiated@two.service\n")
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_lacks(out, "reloading the following units:")
         assert_lacks(out, "\nrestarting the following units:")
-        assert_contains(out, "\nstarting the following units: instantiated@one.service, instantiated@two.service\n")
+        assert_contains(out, "\nstarting the following units: instantiated@one.service, instantiated@three.with.dot.service, instantiated@two.service\n")
         assert_lacks(out, "the following new units were started:")
 
     with subtest("failing units"):
