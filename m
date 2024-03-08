From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: allow overriding requireSigning/allowAddonSideload on wrapper
Date: Fri, 08 Mar 2024 22:53:52 +0000
Message-ID: <294369.patch.449d85bb1780@nixpkgs.nixlore.dev>
In-Reply-To: <294369@nixpkgs.nixlore.dev>
References: <294369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294369/commits/449d85bb17807efd75d094fc245cfcaf89595572
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/wrapper.nix         | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a2b97577c8d3..4283b1c9a59a 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -22,13 +22,13 @@
 
 ## configurability of the wrapper itself
 
-browser:
+browser':
 
 let
   wrapper =
-    { applicationName ? browser.binaryName or (lib.getName browser)
+    { applicationName ? browser'.binaryName or (lib.getName browser')
     , pname ? applicationName
-    , version ? lib.getVersion browser
+    , version ? lib.getVersion browser'
     , desktopName ? # applicationName with first letter capitalized
       (lib.toUpper (lib.substring 0 1 applicationName) + lib.substring 1 (-1) applicationName)
     , nameSuffix ? ""
@@ -49,11 +49,16 @@ let
     # https://mozilla.github.io/policy-templates/
     , extraPolicies ? {}
     , extraPoliciesFiles ? []
-    , libName ? browser.libName or "firefox" # Important for tor package or the like
+    , libName ? browser'.libName or "firefox" # Important for tor package or the like
     , nixExtensions ? null
+
+    , requireSigning ? browser'.requireSigning
+    , allowAddonSideload ? browser'.allowAddonSideload
     }:
 
     let
+      browser = browser'.override { inherit requireSigning allowAddonSideload; };
+
       ffmpegSupport = browser.ffmpegSupport or false;
       gssSupport = browser.gssSupport or false;
       alsaSupport = browser.alsaSupport or false;
