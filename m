From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teams/octodns: init, add anthonyroussel
Date: Tue, 29 Apr 2025 19:41:54 +0000
Message-ID: <402889.patch.b6af21698ab6@nixpkgs.nixlore.dev>
In-Reply-To: <402889@nixpkgs.nixlore.dev>
References: <402889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402889/commits/b6af21698ab623d7e9794d26bc7a431efdf7680e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                                   | 6 ++++++
 pkgs/tools/networking/octodns/default.nix                   | 2 +-
 pkgs/tools/networking/octodns/providers/bind/package.nix    | 2 +-
 .../networking/octodns/providers/cloudflare/package.nix     | 2 +-
 pkgs/tools/networking/octodns/providers/ddns/package.nix    | 2 +-
 pkgs/tools/networking/octodns/providers/gandi/package.nix   | 2 +-
 pkgs/tools/networking/octodns/providers/hetzner/package.nix | 2 +-
 .../tools/networking/octodns/providers/powerdns/package.nix | 2 +-
 pkgs/tools/networking/octodns/providers/transip/package.nix | 2 +-
 9 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3cf63125f0e7..ccf5e1021c1f 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -924,6 +924,12 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  octodns = {
+    members = [ anthonyroussel ];
+    scope = "Maintain the ecosystem around OctoDNS";
+    shortName = "OctoDNS";
+  };
+
   openstack = {
     members = [
       SuperSandro2000
diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
index d59389f8b273..8593326ddfe2 100644
--- a/pkgs/tools/networking/octodns/default.nix
+++ b/pkgs/tools/networking/octodns/default.nix
@@ -74,6 +74,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/octodns/octodns";
     changelog = "https://github.com/octodns/octodns/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = [ maintainers.anthonyroussel ];
+    maintainers = teams.octodns.members;
   };
 }
diff --git a/pkgs/tools/networking/octodns/providers/bind/package.nix b/pkgs/tools/networking/octodns/providers/bind/package.nix
index 6d9ddd5afdc6..f61d1e276b8c 100644
--- a/pkgs/tools/networking/octodns/providers/bind/package.nix
+++ b/pkgs/tools/networking/octodns/providers/bind/package.nix
@@ -45,6 +45,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/octodns/octodns-bind";
     changelog = "https://github.com/octodns/octodns-bind/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = teams.octodns.members;
   };
 }
diff --git a/pkgs/tools/networking/octodns/providers/cloudflare/package.nix b/pkgs/tools/networking/octodns/providers/cloudflare/package.nix
index 11e924e57a10..9dbd63e272d5 100644
--- a/pkgs/tools/networking/octodns/providers/cloudflare/package.nix
+++ b/pkgs/tools/networking/octodns/providers/cloudflare/package.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/octodns/octodns-cloudflare/";
     changelog = "https://github.com/octodns/octodns-cloudflare/blob/${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ret2pop ];
+    maintainers = lib.teams.octodns.members ++ [ lib.maintainers.ret2pop ];
   };
 }
diff --git a/pkgs/tools/networking/octodns/providers/ddns/package.nix b/pkgs/tools/networking/octodns/providers/ddns/package.nix
index d03bf30653b8..084e96636c20 100644
--- a/pkgs/tools/networking/octodns/providers/ddns/package.nix
+++ b/pkgs/tools/networking/octodns/providers/ddns/package.nix
@@ -48,6 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/octodns/octodns-ddns";
     changelog = "https://github.com/octodns/octodns-ddns/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.provokateurin ];
+    maintainers = lib.teams.octodns.members ++ [ lib.maintainers.provokateurin ];
   };
 }
diff --git a/pkgs/tools/networking/octodns/providers/gandi/package.nix b/pkgs/tools/networking/octodns/providers/gandi/package.nix
index 1c5fb133443d..fd9959efec7d 100644
--- a/pkgs/tools/networking/octodns/providers/gandi/package.nix
+++ b/pkgs/tools/networking/octodns/providers/gandi/package.nix
@@ -45,6 +45,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/octodns/octodns-gandi";
     changelog = "https://github.com/octodns/octodns-gandi/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ onny ];
+    maintainers = teams.octodns.members ++ [ maintainers.onny ];
   };
 }
diff --git a/pkgs/tools/networking/octodns/providers/hetzner/package.nix b/pkgs/tools/networking/octodns/providers/hetzner/package.nix
index e33451922fef..003af5b528f9 100644
--- a/pkgs/tools/networking/octodns/providers/hetzner/package.nix
+++ b/pkgs/tools/networking/octodns/providers/hetzner/package.nix
@@ -46,6 +46,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/octodns/octodns-hetzner/";
     changelog = "https://github.com/octodns/octodns-hetzner/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = teams.octodns.members;
   };
 }
diff --git a/pkgs/tools/networking/octodns/providers/powerdns/package.nix b/pkgs/tools/networking/octodns/providers/powerdns/package.nix
index 844b902bfd0a..aeb8c6abe8db 100644
--- a/pkgs/tools/networking/octodns/providers/powerdns/package.nix
+++ b/pkgs/tools/networking/octodns/providers/powerdns/package.nix
@@ -47,6 +47,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/octodns/octodns-powerdns/";
     changelog = "https://github.com/octodns/octodns-powerdns/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = teams.octodns.members;
   };
 }
diff --git a/pkgs/tools/networking/octodns/providers/transip/package.nix b/pkgs/tools/networking/octodns/providers/transip/package.nix
index 70557d0ae799..6fdd6fa64732 100644
--- a/pkgs/tools/networking/octodns/providers/transip/package.nix
+++ b/pkgs/tools/networking/octodns/providers/transip/package.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/octodns/octodns-transip";
     changelog = "https://github.com/octodns/octodns-transip/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.provokateurin ];
+    maintainers = lib.teams.octodns.members ++ [ lib.maintainers.provokateurin ];
   };
 }
