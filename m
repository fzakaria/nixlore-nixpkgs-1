From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] command-not-found: migrate to pkgs/by-name
Date: Sun, 08 Jun 2025 17:08:21 +0000
Message-ID: <415070.patch.c5111a0be207@nixpkgs.nixlore.dev>
In-Reply-To: <415070@nixpkgs.nixlore.dev>
References: <415070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415070/commits/c5111a0be2074450472d946c44b1bdd234299ad5
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Migrated command-not-found to pkgs/by-name
- Introduced the `programs.command-not-found.package` option
  to allow users to override the default package
---
 .../command-not-found/command-not-found.nix   | 46 ++++-----
 .../command-not-found/command-not-found.pl    | 95 -------------------
 .../co/command-not-found/command-not-found.pl | 95 +++++++++++++++++++
 pkgs/by-name/co/command-not-found/package.nix | 29 ++++++
 4 files changed, 144 insertions(+), 121 deletions(-)
 delete mode 100644 nixos/modules/programs/command-not-found/command-not-found.pl
 create mode 100644 pkgs/by-name/co/command-not-found/command-not-found.pl
 create mode 100644 pkgs/by-name/co/command-not-found/package.nix

diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
index 40ee958a0a49..b2464280073c 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.nix
+++ b/nixos/modules/programs/command-not-found/command-not-found.nix
@@ -12,23 +12,18 @@
 
 let
   cfg = config.programs.command-not-found;
-  commandNotFound = pkgs.replaceVarsWith {
-    name = "command-not-found";
-    dir = "bin";
-    src = ./command-not-found.pl;
-    isExecutable = true;
-    replacements = {
-      inherit (cfg) dbPath;
-      perl = pkgs.perl.withPackages (p: [
-        p.DBDSQLite
-        p.StringShellQuote
-      ]);
-    };
-  };
-
 in
-
 {
+  imports = [
+    (lib.mkRemovedOptionModule
+      [
+        "programs"
+        "command-not-found"
+        "dbPath"
+      ]
+      "Use programs.command-not-found.package = pkgs.command-not-found.override { dbPath = \"\"; } instead."
+    )
+  ];
   options.programs.command-not-found = {
 
     enable = lib.mkOption {
@@ -46,39 +41,38 @@ in
       '';
     };
 
-    dbPath = lib.mkOption {
-      default = "/nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite";
-      description = ''
-        Absolute path to programs.sqlite.
+    package = lib.mkPackageOption pkgs "command-not-found" {
+      extraDescription = ''
+        To specify a custom `programs.sqlite` file, you can override the package as follows:
+
+        package = pkgs.command-not-found.override { dbPath = "/absolute/path/to/programs.sqlite"; };
 
-        By default this file will be provided by your channel
-        (nixexprs.tar.xz).
+        By default, this file is provided by your channel via `nixexprs.tar.xz`.
       '';
-      type = lib.types.path;
     };
   };
 
   config = lib.mkIf cfg.enable {
     programs.bash.interactiveShellInit = ''
       command_not_found_handle() {
-        '${commandNotFound}/bin/command-not-found' "$@"
+        '${lib.getExe cfg.package}' "$@"
       }
     '';
 
     programs.zsh.interactiveShellInit = ''
       command_not_found_handler() {
-        '${commandNotFound}/bin/command-not-found' "$@"
+        '${lib.getExe cfg.package}' "$@"
       }
     '';
 
     # NOTE: Fish by itself checks for nixos command-not-found, let's instead makes it explicit.
     programs.fish.interactiveShellInit = ''
       function fish_command_not_found
-         "${commandNotFound}/bin/command-not-found" $argv
+         "${lib.getExe cfg.package}" $argv
       end
     '';
 
-    environment.systemPackages = [ commandNotFound ];
+    environment.systemPackages = [ cfg.package ];
   };
 
 }
diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
deleted file mode 100644
index 64f0f1a49877..000000000000
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ /dev/null
@@ -1,95 +0,0 @@
-#! @perl@/bin/perl -w
-
-use strict;
-use DBI;
-use DBD::SQLite;
-use String::ShellQuote;
-use Config;
-
-my $program = $ARGV[0];
-
-my $dbPath = "@dbPath@";
-
-if (! -e $dbPath) {
-    print STDERR "$program: command not found\n";
-    print STDERR "\n";
-    print STDERR "command-not-found: Missing package database\n";
-    print STDERR "command-not-found is a tool for searching for missing packages.\n";
-    print STDERR "No database was found, this likely means the database hasn't been generated yet.\n";
-    print STDERR "This tool requires nix-channels to generate the database for the `nixos` channel.\n";
-    print STDERR "\n";
-    print STDERR "If you are using nix-channels you can run:\n";
-    print STDERR "    sudo nix-channels --update\n";
-    print STDERR "\n";
-    print STDERR "If you are using flakes, see nix-index and nix-index-database.\n";
-    print STDERR "\n";
-    print STDERR "If you would like to disable this message you can set:\n";
-    print STDERR "    programs.command-not-found.enable = false;\n";
-    exit 127;
-}
-
-my $dbh = DBI->connect("dbi:SQLite:dbname=$dbPath", "", "")
-    or die "cannot open database `$dbPath'";
-$dbh->{RaiseError} = 0;
-$dbh->{PrintError} = 0;
-
-my $system = $ENV{"NIX_SYSTEM"} // $Config{myarchname};
-
-my $res = $dbh->selectall_arrayref(
-    "select package from Programs where system = ? and name = ?",
-    { Slice => {} }, $system, $program);
-
-my $len = !defined $res ? 0 : scalar @$res;
-
-if ($len == 0) {
-    print STDERR "$program: command not found\n";
-} elsif ($len == 1) {
-    my $package = @$res[0]->{package};
-    if ($ENV{"NIX_AUTO_RUN"} // "") {
-        if ($ENV{"NIX_AUTO_RUN_INTERACTIVE"} // "") {
-            while (1) {
-                print STDERR "'$program' from package '$package' will be run, confirm? [yn]: ";
-                chomp(my $comfirm = <STDIN>);
-                if (lc $comfirm eq "n") {
-                    exit 0;
-                } elsif (lc $comfirm eq "y") {
-                    last;
-                }
-            }
-        }
-        exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
-    } else {
-        print STDERR <<EOF;
-The program '$program' is not in your PATH. You can make it available in an
-ephemeral shell by typing:
-  nix-shell -p $package
-EOF
-    }
-} else {
-    if ($ENV{"NIX_AUTO_RUN"} // "") {
-        print STDERR "Select a package that provides '$program':\n";
-        for my $i (0 .. $len - 1) {
-            print STDERR "  [", $i + 1, "]: @$res[$i]->{package}\n";
-        }
-        my $choice = 0;
-        while (1) { # exec will break this loop
-            no warnings "numeric";
-            print STDERR "Your choice [1-${len}]: ";
-            # 0 can be invalid user input like non-number string
-            # so we start from 1
-            $choice = <STDIN> + 0;
-            if (1 <= $choice && $choice <= $len) {
-                exec("nix-shell", "-p", @$res[$choice - 1]->{package},
-                    "--run", shell_quote("exec", @ARGV));
-            }
-        }
-    } else {
-        print STDERR <<EOF;
-The program '$program' is not in your PATH. It is provided by several packages.
-You can make it available in an ephemeral shell by typing one of the following:
-EOF
-        print STDERR "  nix-shell -p $_->{package}\n" foreach @$res;
-    }
-}
-
-exit 127;
diff --git a/pkgs/by-name/co/command-not-found/command-not-found.pl b/pkgs/by-name/co/command-not-found/command-not-found.pl
new file mode 100644
index 000000000000..64f0f1a49877
--- /dev/null
+++ b/pkgs/by-name/co/command-not-found/command-not-found.pl
@@ -0,0 +1,95 @@
+#! @perl@/bin/perl -w
+
+use strict;
+use DBI;
+use DBD::SQLite;
+use String::ShellQuote;
+use Config;
+
+my $program = $ARGV[0];
+
+my $dbPath = "@dbPath@";
+
+if (! -e $dbPath) {
+    print STDERR "$program: command not found\n";
+    print STDERR "\n";
+    print STDERR "command-not-found: Missing package database\n";
+    print STDERR "command-not-found is a tool for searching for missing packages.\n";
+    print STDERR "No database was found, this likely means the database hasn't been generated yet.\n";
+    print STDERR "This tool requires nix-channels to generate the database for the `nixos` channel.\n";
+    print STDERR "\n";
+    print STDERR "If you are using nix-channels you can run:\n";
+    print STDERR "    sudo nix-channels --update\n";
+    print STDERR "\n";
+    print STDERR "If you are using flakes, see nix-index and nix-index-database.\n";
+    print STDERR "\n";
+    print STDERR "If you would like to disable this message you can set:\n";
+    print STDERR "    programs.command-not-found.enable = false;\n";
+    exit 127;
+}
+
+my $dbh = DBI->connect("dbi:SQLite:dbname=$dbPath", "", "")
+    or die "cannot open database `$dbPath'";
+$dbh->{RaiseError} = 0;
+$dbh->{PrintError} = 0;
+
+my $system = $ENV{"NIX_SYSTEM"} // $Config{myarchname};
+
+my $res = $dbh->selectall_arrayref(
+    "select package from Programs where system = ? and name = ?",
+    { Slice => {} }, $system, $program);
+
+my $len = !defined $res ? 0 : scalar @$res;
+
+if ($len == 0) {
+    print STDERR "$program: command not found\n";
+} elsif ($len == 1) {
+    my $package = @$res[0]->{package};
+    if ($ENV{"NIX_AUTO_RUN"} // "") {
+        if ($ENV{"NIX_AUTO_RUN_INTERACTIVE"} // "") {
+            while (1) {
+                print STDERR "'$program' from package '$package' will be run, confirm? [yn]: ";
+                chomp(my $comfirm = <STDIN>);
+                if (lc $comfirm eq "n") {
+                    exit 0;
+                } elsif (lc $comfirm eq "y") {
+                    last;
+                }
+            }
+        }
+        exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
+    } else {
+        print STDERR <<EOF;
+The program '$program' is not in your PATH. You can make it available in an
+ephemeral shell by typing:
+  nix-shell -p $package
+EOF
+    }
+} else {
+    if ($ENV{"NIX_AUTO_RUN"} // "") {
+        print STDERR "Select a package that provides '$program':\n";
+        for my $i (0 .. $len - 1) {
+            print STDERR "  [", $i + 1, "]: @$res[$i]->{package}\n";
+        }
+        my $choice = 0;
+        while (1) { # exec will break this loop
+            no warnings "numeric";
+            print STDERR "Your choice [1-${len}]: ";
+            # 0 can be invalid user input like non-number string
+            # so we start from 1
+            $choice = <STDIN> + 0;
+            if (1 <= $choice && $choice <= $len) {
+                exec("nix-shell", "-p", @$res[$choice - 1]->{package},
+                    "--run", shell_quote("exec", @ARGV));
+            }
+        }
+    } else {
+        print STDERR <<EOF;
+The program '$program' is not in your PATH. It is provided by several packages.
+You can make it available in an ephemeral shell by typing one of the following:
+EOF
+        print STDERR "  nix-shell -p $_->{package}\n" foreach @$res;
+    }
+}
+
+exit 127;
diff --git a/pkgs/by-name/co/command-not-found/package.nix b/pkgs/by-name/co/command-not-found/package.nix
new file mode 100644
index 000000000000..105af6176b65
--- /dev/null
+++ b/pkgs/by-name/co/command-not-found/package.nix
@@ -0,0 +1,29 @@
+{
+  replaceVarsWith,
+  perl,
+  dbPath ? "/nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite",
+}:
+replaceVarsWith {
+  name = "command-not-found";
+  dir = "bin";
+
+  src = ./command-not-found.pl;
+  isExecutable = true;
+
+  replacements = {
+    inherit dbPath;
+    perl = perl.withPackages (p: [
+      p.DBDSQLite
+      p.StringShellQuote
+    ]);
+  };
+
+  passthru = {
+    inherit dbPath;
+  };
+
+  meta = {
+    description = "Provides package suggestions when a command is not found";
+    mainProgram = "command-not-found";
+  };
+}
