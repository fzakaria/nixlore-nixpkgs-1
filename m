From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] omnissa-horizon-client: fix libxml2 build incompatibility
Date: Thu, 24 Apr 2025 19:20:43 +0000
Message-ID: <401532.patch.29761d49ba4a@nixpkgs.nixlore.dev>
In-Reply-To: <401532@nixpkgs.nixlore.dev>
References: <401532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401532/commits/29761d49ba4ab32f1c65d1179d36bd5c9dfed031
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking ABI change for libxml2 recently, need to override to use
supported libxml version.

Signed-off-by: Manuel Hutter <manuel@hutter.io>
---
 .../om/omnissa-horizon-client/package.nix       | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 1f33423397ef..f33afecb0e96 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -97,7 +97,6 @@ let
           libudev0-shim
           libuuid
           libv4l
-          libxml2
           pango
           pcsclite
           pixman
@@ -116,6 +115,22 @@ let
           xorg.libXtst
           zlib
 
+          # c.f. https://github.com/NixOS/nixpkgs/pull/418543
+          (libxml2.overrideAttrs (oldAttrs: rec {
+            version = "2.13.8";
+            src = fetchurl {
+              url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
+              hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
+            };
+            meta = oldAttrs.meta // {
+              knownVulnerabilities = oldAttrs.meta.knownVulnerabilities or [ ] ++ [
+                "CVE-2025-49794"
+                "CVE-2025-49796"
+                "CVE-2025-6021"
+              ];
+            };
+          }))
+
           (writeTextDir "etc/omnissa/config" configText)
         ];
     };
