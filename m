From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] wip
Date: Thu, 02 Nov 2023 07:59:01 +0000
Message-ID: <264967.patch.34e8f58cb3da@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/34e8f58cb3da823cca992c0f31790cbb75f81290
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md   | 1 +
 nixos/modules/services/networking/knot.nix          | 2 ++
 nixos/modules/services/networking/pdns-recursor.nix | 2 ++
 nixos/modules/services/networking/tinydns.nix       | 3 +++
 nixos/tests/knot.nix                                | 6 ------
 nixos/tests/ncdns.nix                               | 3 ---
 6 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index df14c7885933..5327b22c1edf 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -5,6 +5,7 @@
 ## Highlights {#sec-release-24.11-highlights}
 
 - NixOS now uses [systemd-networkd](#opt-systemd.network.enable) as its default networking backend. With networkd, many network configurations which previously required use of [](#opt-networking.localCommands) can be expressed declaratively. Networkd's connection management is also significantly more reliable than the scripted networking implementation previously in use by default. If you wish to continue using scripted networking, set [](#opt-networking.useNetworkd) to `false`.
+- This also means that systemd-resolved is enabled by default. Its stub resolver will bind to port 53 if it is not occupied, which may result in other DNS servers failing to start.
 
 ## New Services {#sec-release-24.11-new-services}
 
diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
index 145b4ad1dd3f..4ea627474568 100644
--- a/nixos/modules/services/networking/knot.nix
+++ b/nixos/modules/services/networking/knot.nix
@@ -269,6 +269,8 @@ in {
       wantedBy = [ "multi-user.target" ];
       wants = [ "network.target" ];
       after = ["network.target" ];
+      # Ensure that knot can bind port 53 before systemd-resolved's stub resolver attempts to.
+      before = [ "systemd-resolved.service" ];
 
       serviceConfig = let
         # https://www.knot-dns.cz/docs/3.3/singlehtml/index.html#pre-requisites
diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index a03a20e6bc6d..6a3c269ba068 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -187,6 +187,8 @@ in {
 
     systemd.services.pdns-recursor = {
       wantedBy = [ "multi-user.target" ];
+      # Ensure that pdns-recursor can bind port 53 before systemd-resolved's stub resolver attempts to.
+      before = [ "systemd-resolved.service" ];
 
       serviceConfig = {
         ExecStart = [ "" "${pkgs.pdns-recursor}/bin/pdns_recursor --config-dir=${configDir}" ];
diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
index 2c44ad49296d..c29079b21a95 100644
--- a/nixos/modules/services/networking/tinydns.nix
+++ b/nixos/modules/services/networking/tinydns.nix
@@ -42,6 +42,9 @@ with lib;
       description = "djbdns tinydns server";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
+      # Ensure that pdns-recursor can bind port 53 before systemd-resolved's stub resolver attempts to.
+      before = [ "systemd-resolved.service" ];
+
       path = with pkgs; [ daemontools djbdns ];
       preStart = ''
         rm -rf /var/lib/tinydns
diff --git a/nixos/tests/knot.nix b/nixos/tests/knot.nix
index 61bb8b8b2167..296d4e8470d7 100644
--- a/nixos/tests/knot.nix
+++ b/nixos/tests/knot.nix
@@ -58,9 +58,6 @@ in {
         ];
       };
 
-      # Occupies port 53 otherwise
-      services.resolved.enable = false;
-
       services.knot.enable = true;
       services.knot.extraArgs = [ "-v" ];
       services.knot.keyFiles = [ tsigFile ];
@@ -118,9 +115,6 @@ in {
         ];
       };
 
-      # Occupies port 53 otherwise
-      services.resolved.enable = false;
-
       services.knot.enable = true;
       services.knot.keyFiles = [ tsigFile ];
       services.knot.extraArgs = [ "-v" ];
diff --git a/nixos/tests/ncdns.nix b/nixos/tests/ncdns.nix
index 243698ead757..3ce39ed3cb55 100644
--- a/nixos/tests/ncdns.nix
+++ b/nixos/tests/ncdns.nix
@@ -58,9 +58,6 @@ in
       identity.address    = "1.0.0.1";
     };
 
-    # Occupies port 53 otherwise
-    services.resolved.enable = false;
-
     services.pdns-recursor.enable = true;
     services.pdns-recursor.resolveNamecoin = true;
 
