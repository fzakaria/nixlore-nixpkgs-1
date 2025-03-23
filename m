From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zabbix: remove not needed vendorHash in versions file
Date: Sun, 23 Mar 2025 18:10:33 +0000
Message-ID: <392468.patch.14e8d4c920e8@nixpkgs.nixlore.dev>
In-Reply-To: <392468@nixpkgs.nixlore.dev>
References: <392468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392468/commits/14e8d4c920e8d2635c2660bdf155ae42e5261a29
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/agent2.nix   | 3 +--
 pkgs/servers/monitoring/zabbix/versions.nix | 3 ---
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index b1bf7cd6f22f..e4e009cc64a7 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -14,7 +14,6 @@ import ./versions.nix (
   {
     version,
     hash,
-    vendorHash ? throw "unsupported version ${version} for zabbix-agent2",
     ...
   }:
   buildGoModule {
@@ -28,7 +27,7 @@ import ./versions.nix (
 
     modRoot = "src/go";
 
-    inherit vendorHash;
+    vendorHash = null;
 
     nativeBuildInputs = [
       autoreconfHook
diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index 2b00d8939412..c477c85ec87f 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -2,16 +2,13 @@ generic: {
   v72 = generic {
     version = "7.2.5";
     hash = "sha256-DQGzk90isqYLNvs3qY/PEIHGg62Ygyot3YeUOhIAg54=";
-    vendorHash = null;
   };
   v70 = generic {
     version = "7.0.11";
     hash = "sha256-r9VNy3bRuFvJAL+ZQEbKjCAS3+AvetnWAwFjLxFVuGU=";
-    vendorHash = null;
   };
   v60 = generic {
     version = "6.0.36";
     hash = "sha256-Ne0OY6NGzTYOn3sDVd+5tfawBu5VBjxNRtlxasubGCk=";
-    vendorHash = null;
   };
 }
