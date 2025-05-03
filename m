From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paretosecurity: 0.2.13 -> 0.2.14
Date: Sat, 03 May 2025 11:43:59 +0000
Message-ID: <403899.patch.a6d0ad89d72a@nixpkgs.nixlore.dev>
In-Reply-To: <403899@nixpkgs.nixlore.dev>
References: <403899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403899/commits/a6d0ad89d72a288337e432126d34cf7b5cd70487
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, improve the URL handler test
---
 nixos/tests/paretosecurity.nix             | 10 ++++++----
 pkgs/by-name/pa/paretosecurity/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/paretosecurity.nix b/nixos/tests/paretosecurity.nix
index bafdffaddecb..5f9562013011 100644
--- a/nixos/tests/paretosecurity.nix
+++ b/nixos/tests/paretosecurity.nix
@@ -117,15 +117,17 @@
     xfce.succeed("xdotool click 1")
     xfce.wait_for_text("Run Checks")
 
-    # Test 5: paretosecurity:// URL handler is registered
-    xfce.succeed("su - alice -c 'xdg-open paretosecurity://foo'")
-
-    # Test 6: Desktop entry
+    # Test 5: Desktop entry
     xfce.succeed("xdotool mousemove 10 10")
     xfce.succeed("xdotool click 1")  # hide the tray icon window
     xfce.succeed("xdotool click 1")  # show the Applications menu
     xfce.succeed("xdotool mousemove 10 200")
     xfce.succeed("xdotool click 1")
     xfce.wait_for_text("Pareto Security")
+
+    # Test 6: paretosecurity:// URL handler is registered
+    xfce.execute("su - alice -c 'xdg-open paretosecurity://foo >/dev/null &'")
+    xfce.wait_for_text("Failed to add device")
+
   '';
 }
diff --git a/pkgs/by-name/pa/paretosecurity/package.nix b/pkgs/by-name/pa/paretosecurity/package.nix
index c9b63a34b459..a7cdc8cccf74 100644
--- a/pkgs/by-name/pa/paretosecurity/package.nix
+++ b/pkgs/by-name/pa/paretosecurity/package.nix
@@ -17,13 +17,13 @@ buildGoModule (finalAttrs: {
     webkitgtk_4_1
   ];
   pname = "paretosecurity";
-  version = "0.2.13";
+  version = "0.2.14";
 
   src = fetchFromGitHub {
     owner = "ParetoSecurity";
     repo = "agent";
     rev = finalAttrs.version;
-    hash = "sha256-G2An1Br/NJcIEKaM/pPEGkJazD9UFypRZ/KLmqkNUTo=";
+    hash = "sha256-/3TTSaio24cuXmPvPVRZE4JqddWYezyAFCqYJRiMG7M=";
   };
 
   vendorHash = "sha256-YnyACP/hJYxi4AWMwr0We4YUTbWwahKAIYN6RnHmzls=";
