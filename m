From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] reformat
Date: Tue, 16 Jan 2024 14:24:55 +0000
Message-ID: <281331.patch.df815998652a@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/df815998652a1d00ce7c059a1e5ef7d7c0548c90
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tests/nixos-test-driver/interactive-redeploy.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/nixos-test-driver/interactive-redeploy.nix b/nixos/tests/nixos-test-driver/interactive-redeploy.nix
index 5346594ee7cb..2b4d789f8d67 100644
--- a/nixos/tests/nixos-test-driver/interactive-redeploy.nix
+++ b/nixos/tests/nixos-test-driver/interactive-redeploy.nix
@@ -12,9 +12,12 @@ let
       {
         environment.etc."custom-test-marker".text = "test-0";
         environment.systemPackages = with pkgs; [ getent ];
-        virtualisation.vlans = [ 1 2 ];
+        virtualisation.vlans = [
+          1
+          2
+        ];
       };
-    nodes.dud = {};
+    nodes.dud = { };
     testScript = ''
       start_all()
       machine.wait_for_unit("multi-user.target")
@@ -35,7 +38,10 @@ let
       {
         environment.etc."custom-test-marker".text = "test-1";
         environment.systemPackages = with pkgs; [ getent ];
-        virtualisation.vlans = [ 1 3 ];
+        virtualisation.vlans = [
+          1
+          3
+        ];
       };
     testScript = ''
       start_all()
