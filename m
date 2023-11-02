From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] fix a bunch of resolved-related test failures
Date: Thu, 02 Nov 2023 07:58:59 +0000
Message-ID: <264967.patch.74200ac2d572@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/74200ac2d57242499367bf1b9006493c988409dc
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cjdns.nix           | 3 +++
 nixos/tests/dnscrypt-proxy2.nix | 2 +-
 nixos/tests/dnsdist.nix         | 3 +++
 nixos/tests/knot.nix            | 4 ++++
 nixos/tests/pdns-recursor.nix   | 3 +++
 nixos/tests/tinydns.nix         | 3 +++
 6 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/cjdns.nix b/nixos/tests/cjdns.nix
index dc5f371c74d8..624f64844e1f 100644
--- a/nixos/tests/cjdns.nix
+++ b/nixos/tests/cjdns.nix
@@ -7,6 +7,9 @@ let
     { ... }:
     { services.cjdns.enable = true;
 
+      # Occupies port 53 otherwise
+      services.resolved.enable = false;
+
       # Turning off DHCP isn't very realistic but makes
       # the sequence of address assignment less stochastic.
       networking.useDHCP = false;
diff --git a/nixos/tests/dnscrypt-proxy2.nix b/nixos/tests/dnscrypt-proxy2.nix
index a75a745d3553..2e7bf7bc2606 100644
--- a/nixos/tests/dnscrypt-proxy2.nix
+++ b/nixos/tests/dnscrypt-proxy2.nix
@@ -31,7 +31,7 @@ in {
   };
 
   testScript = ''
-    client.wait_for_unit("dnsmasq")
+    client.wait_for_unit("systemd-resolved")
     client.wait_for_unit("dnscrypt-proxy2")
     client.wait_until_succeeds("ss --numeric --udp --listening | grep -q ${toString localProxyPort}")
   '';
diff --git a/nixos/tests/dnsdist.nix b/nixos/tests/dnsdist.nix
index 9921be419a75..787c36ba55f6 100644
--- a/nixos/tests/dnsdist.nix
+++ b/nixos/tests/dnsdist.nix
@@ -23,6 +23,9 @@ let
           1.0.168.192.in-addr.arpa IN PTR ns.example.org.
         '';
       };
+
+      # Occupies port 53 otherwise
+      services.resolved.enable = false;
     };
     services.dnsdist = {
       enable = true;
diff --git a/nixos/tests/knot.nix b/nixos/tests/knot.nix
index 4441fed6ef50..968355c2af51 100644
--- a/nixos/tests/knot.nix
+++ b/nixos/tests/knot.nix
@@ -57,6 +57,10 @@ in {
           { address = "fd00::1"; prefixLength = 64; }
         ];
       };
+
+      # Occupies port 53 otherwise
+      services.resolved.enable = false;
+
       services.knot.enable = true;
       services.knot.extraArgs = [ "-v" ];
       services.knot.keyFiles = [ tsigFile ];
diff --git a/nixos/tests/pdns-recursor.nix b/nixos/tests/pdns-recursor.nix
index 14f1b7ea8a35..1f00ed0ad244 100644
--- a/nixos/tests/pdns-recursor.nix
+++ b/nixos/tests/pdns-recursor.nix
@@ -5,6 +5,9 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     services.pdns-recursor.enable = true;
     services.pdns-recursor.exportHosts= true;
     networking.hosts."192.0.2.1" = [ "example.com" ];
+
+    # Occupies port 53 otherwise
+    services.resolved.enable = false;
   };
 
   testScript = ''
diff --git a/nixos/tests/tinydns.nix b/nixos/tests/tinydns.nix
index 124508bc004b..fc44f4dd1959 100644
--- a/nixos/tests/tinydns.nix
+++ b/nixos/tests/tinydns.nix
@@ -16,6 +16,9 @@ import ./make-test-python.nix ({ lib, ...} : {
           +.bla.foo.bar:1.2.3.4:300
         '';
       };
+
+      # Occupies port 53 otherwise
+      services.resolved.enable = false;
     };
   };
   testScript = ''
