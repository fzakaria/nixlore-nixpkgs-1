From: "Jeff Huffman" <tejing@tejing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/activation: prevent error during NIXOS_LUSTRATE install
Date: Wed, 16 Oct 2024 14:19:16 +0000
Message-ID: <349049.patch.898c9e3c91fa@nixpkgs.nixlore.dev>
In-Reply-To: <349049@nixpkgs.nixlore.dev>
References: <349049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349049/commits/898c9e3c91fa9ce29e8de21c8365653d1af74db9
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/activation/switch-to-configuration.pl       | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 4beca4f0a42a..2632a472f9ae 100755
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -41,10 +41,6 @@ use Fcntl ':flock';
 my $out = "@out@";
 # System closure path to switch to
 my $toplevel = "@toplevel@";
-# Path to the directory containing systemd tools of the old system
-my $cur_systemd = abs_path("/run/current-system/sw/bin");
-# Path to the systemd store path of the new system
-my $new_systemd = "@systemd@";
 
 # To be robust against interruption, record what units need to be started etc.
 # We read these files again every time this script starts to make sure we continue
@@ -118,6 +114,12 @@ if ($action eq "boot") {
     exit(0);
 }
 
+# Path to the directory containing systemd tools of the old system
+# Needs to be after the "boot" action exits, as this directory will not exist when doing a NIXOS_LUSTRATE install
+my $cur_systemd = abs_path("/run/current-system/sw/bin");
+# Path to the systemd store path of the new system
+my $new_systemd = "@systemd@";
+
 # Check if we can activate the new configuration.
 my $cur_init_interface_version = read_file("/run/current-system/init-interface-version", err_mode => "quiet") // "";
 my $new_init_interface_version = read_file("$toplevel/init-interface-version");
