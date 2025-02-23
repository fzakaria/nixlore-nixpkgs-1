From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freshrss: 1.25.0 -> 1.26.0
Date: Sun, 23 Feb 2025 16:07:46 +0000
Message-ID: <384546.patch.147262748cbf@nixpkgs.nixlore.dev>
In-Reply-To: <384546@nixpkgs.nixlore.dev>
References: <384546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384546/commits/147262748cbf1db4afff35ce2a4f279580d83f09
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FreshRSS/FreshRSS/compare/1.25.0...1.26.0
---
 nixos/tests/freshrss/none-auth.nix         | 2 +-
 pkgs/servers/web-apps/freshrss/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/freshrss/none-auth.nix b/nixos/tests/freshrss/none-auth.nix
index 1e504a869534..97c950b4b514 100644
--- a/nixos/tests/freshrss/none-auth.nix
+++ b/nixos/tests/freshrss/none-auth.nix
@@ -18,7 +18,7 @@ import ../make-test-python.nix (
       machine.wait_for_unit("multi-user.target")
       machine.wait_for_open_port(80)
       response = machine.succeed("curl -vvv -s http://localhost:80/i/")
-      assert '<title>Main stream · FreshRSS</title>' in response, "FreshRSS stream page didn't load successfully"
+      assert '<title> · FreshRSS</title>' in response, "FreshRSS stream page didn't load successfully"
     '';
   }
 )
diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
index 645e9ea58848..bd43da2e96fa 100644
--- a/pkgs/servers/web-apps/freshrss/default.nix
+++ b/pkgs/servers/web-apps/freshrss/default.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "FreshRSS";
-  version = "1.25.0";
+  version = "1.26.0";
 
   src = fetchFromGitHub {
     owner = "FreshRSS";
     repo = "FreshRSS";
     rev = version;
-    hash = "sha256-jBIU8xxXsl/67sebo8MS59Q0dWBTe0tO+xpVf1/uo0c=";
+    hash = "sha256-J3YYx2enB8NHxgWUcJHStd5LkGRIB6dx3avbjhyIs3Q=";
   };
 
   postPatch = ''
