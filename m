From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "pebble: 2.4.0 -> 2.6.0 and fix version info"
Date: Fri, 02 Aug 2024 09:07:43 +0000
Message-ID: <331718.patch.41c4517239f3@nixpkgs.nixlore.dev>
In-Reply-To: <331718@nixpkgs.nixlore.dev>
References: <331718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331718/commits/41c4517239f357b7c7e99c332b5bec0ec2d6481c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pebble/default.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/admin/pebble/default.nix b/pkgs/tools/admin/pebble/default.nix
index 703ca1ff6c86..384cc0f3d928 100644
--- a/pkgs/tools/admin/pebble/default.nix
+++ b/pkgs/tools/admin/pebble/default.nix
@@ -7,32 +7,27 @@
 
 buildGoModule rec {
   pname = "pebble";
-  version = "2.6.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "letsencrypt";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-YPU/bl7h6rOWg+5ut0Thn2UupeKpJ7u4KXc2svIeZEM=";
+    sha256 = "0sh67bzq3hlagk73w2kp45viq15g2rcxm760jk9fqshamq784m6m";
   };
 
   vendorHash = null;
 
-  ldflags = [
-    "-s" "-w"
-    "-X main.version=${version}"
-  ];
-
   passthru.tests = {
     smoke-test = nixosTests.acme;
   };
 
   meta = {
+    # ca/ca.go:374:67: 9223372038 (untyped int constant) overflows uint
+    broken = stdenv.hostPlatform.is32bit;
     homepage = "https://github.com/letsencrypt/pebble";
-    description = "Small RFC 8555 ACME test server";
-    longDescription = "Miniature version of Boulder, Pebble is a small RFC 8555 ACME test server not suited for a production CA";
+    description = "Miniature version of Boulder, Pebble is a small RFC 8555 ACME test server not suited for a production CA";
     license = [ lib.licenses.mpl20 ];
-    mainProgram = "pebble";
     maintainers = lib.teams.acme.members;
   };
 }
