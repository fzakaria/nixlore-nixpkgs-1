From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/48] buildEnv: use structuredAttrs
Date: Fri, 27 Oct 2023 11:34:14 +0000
Message-ID: <263773.patch.b22879877ca5@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/b22879877ca5305f08a582177dc384b23f5e9b00
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/builder.pl  | 32 ++++++++++---------------
 pkgs/build-support/buildenv/default.nix |  9 ++++---
 2 files changed, 17 insertions(+), 24 deletions(-)

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index 975e76df05c0..956ee85fe2ae 100755
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -13,10 +13,15 @@ STDOUT->autoflush(1);
 $SIG{__WARN__} = sub { warn "warning: ", @_ };
 $SIG{__DIE__}  = sub { die "error: ", @_ };
 
-my $out = $ENV{"out"};
-my $extraPrefix = $ENV{"extraPrefix"};
+open my $fh, '<', '.attrs.json' or die "Can't open file $!";
+my $attrsJson = do { local $/; <$fh> };
+close $fh;
 
-my @pathsToLink = split ' ', $ENV{"pathsToLink"};
+my $nixAttrs = decode_json($attrsJson);
+my $out = $nixAttrs->{outputs}->{out};
+my $extraPrefix = $nixAttrs->{extraPrefix};
+
+my @pathsToLink = @{$nixAttrs->{pathsToLink}};
 
 sub isInPathsToLink {
     my $path = shift;
@@ -218,24 +223,13 @@ sub addPkg {
     }
 }
 
-# Read packages list.
-my $pkgs;
-
-if (exists $ENV{"pkgsPath"}) {
-    open FILE, $ENV{"pkgsPath"};
-    $pkgs = <FILE>;
-    close FILE;
-} else {
-    $pkgs = $ENV{"pkgs"}
-}
-
 # Symlink to the packages that have been installed explicitly by the
 # user.
-for my $pkg (@{decode_json $pkgs}) {
+for my $pkg (@{$nixAttrs->{pkgs}}) {
     for my $path (@{$pkg->{paths}}) {
         addPkg($path,
-               $ENV{"ignoreCollisions"} eq "1",
-               $ENV{"checkCollisionContents"} eq "1",
+               $nixAttrs->{ignoreCollisions},
+               $nixAttrs->{checkCollisionContents},
                $pkg->{priority})
            if -e $path;
     }
@@ -251,7 +245,7 @@ while (scalar(keys %postponed) > 0) {
     my @pkgDirs = keys %postponed;
     %postponed = ();
     foreach my $pkgDir (sort @pkgDirs) {
-        addPkg($pkgDir, 2, $ENV{"checkCollisionContents"} eq "1", $priorityCounter++);
+        addPkg($pkgDir, 2, $nixAttrs->{checkCollisionContents}, $priorityCounter++);
     }
 }
 
@@ -277,7 +271,7 @@ foreach my $relName (sort keys %symlinks) {
 print STDERR "created $nrLinks symlinks in user environment\n";
 
 
-my $manifest = $ENV{"manifest"};
+my $manifest = $nixAttrs->{manifest};
 if ($manifest) {
     symlink($manifest, "$out/manifest") or die "cannot create manifest";
 }
diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 786a2ad5da02..7d99f710d719 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -51,11 +51,11 @@ let
 in
 
 runCommand name
-  rec {
+  {
     inherit manifest ignoreCollisions checkCollisionContents passthru
             meta pathsToLink extraPrefix postBuild
             nativeBuildInputs buildInputs;
-    pkgs = builtins.toJSON (map (drv: {
+    pkgs = map (drv: {
       paths =
         # First add the usual output(s): respect if user has chosen explicitly,
         # and otherwise use `meta.outputsToInstall`. The attribute is guaranteed
@@ -69,11 +69,10 @@ runCommand name
         ++ lib.filter (p: p!=null)
           (builtins.map (outName: drv.${outName} or null) extraOutputsToInstall);
       priority = drv.meta.priority or 5;
-    }) paths);
+    }) paths;
     preferLocalBuild = true;
     allowSubstitutes = false;
-    # XXX: The size is somewhat arbitrary
-    passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
+    __structuredAttrs = true;
   }
   ''
     ${buildPackages.perl}/bin/perl -w ${builder}
