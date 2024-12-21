From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] fish: use runTest for the nixos test
Date: Sat, 21 Dec 2024 22:38:56 +0000
Message-ID: <367229.patch.15433ca1a804@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229/commits/15433ca1a804647842af6047049202deb457c69b
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/fish.nix      | 31 +++++++++++++++----------------
 2 files changed, 16 insertions(+), 17 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f919e5f5a141..24b7487d38a2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -396,7 +396,7 @@ in {
   firejail = handleTest ./firejail.nix {};
   firewall = handleTest ./firewall.nix { nftables = false; };
   firewall-nftables = handleTest ./firewall.nix { nftables = true; };
-  fish = handleTest ./fish.nix {};
+  fish = runTest ./fish.nix;
   flannel = handleTestOn ["x86_64-linux"] ./flannel.nix {};
   flaresolverr = handleTest ./flaresolverr.nix {};
   flood = handleTest ./flood.nix {};
diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
index 99587a58e965..86d6a3b9800e 100644
--- a/nixos/tests/fish.nix
+++ b/nixos/tests/fish.nix
@@ -1,20 +1,20 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "fish";
+{
+  name = "fish";
 
-    nodes.machine =
-      { pkgs, ... }:
+  nodes.machine =
+    { pkgs, ... }:
 
-      {
-        programs.fish.enable = true;
-        environment.systemPackages = with pkgs; [
-          coreutils
-          procps # kill collides with coreutils' to test https://github.com/NixOS/nixpkgs/issues/56432
-        ];
-      };
+    {
+      programs.fish.enable = true;
+      environment.systemPackages = with pkgs; [
+        coreutils
+        procps # kill collides with coreutils' to test https://github.com/NixOS/nixpkgs/issues/56432
+      ];
+    };
 
-    testScript = ''
+  testScript =
+    #python
+    ''
       start_all()
       machine.wait_for_file("/etc/fish/generated_completions/coreutils.fish")
       machine.wait_for_file("/etc/fish/generated_completions/kill.fish")
@@ -22,5 +22,4 @@ import ./make-test-python.nix (
           "fish -ic 'echo $fish_complete_path' | grep -q '/share/fish/completions /etc/fish/generated_completions /root/.local/share/fish/generated_completions$'"
       )
     '';
-  }
-)
+}
