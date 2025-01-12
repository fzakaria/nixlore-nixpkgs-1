From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnv: nuke /usr/share/vulkan
Date: Sun, 12 Jan 2025 16:32:43 +0000
Message-ID: <373231.patch.e281225b5d35@nixpkgs.nixlore.dev>
In-Reply-To: <373231@nixpkgs.nixlore.dev>
References: <373231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373231/commits/e281225b5d35b29ff116b4a9fe8f7fb767c14a58
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should never need to look there on NixOS.
---
 pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
index a2d0bf610d80..13484d0cdfe7 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
@@ -219,6 +219,12 @@ let
       ${pkgs.pkgsBuildBuild.glib.dev}/bin/glib-compile-schemas $out/usr/share/glib-2.0/schemas
     fi
 
+    # Prevent the loader from finding drivers and layers in two different places,
+    # which REALLY confuses some modules (gamescope-wsi) that are not reentrant.
+    # This is kind of a hack, because we WANT to search those paths when on non-NixOS,
+    # but not when in a fhsenv. FIXME: maybe we should just make the loader check?
+    rm -rf $out/usr/share/vulkan
+
     ${extraBuildCommands}
     ${lib.optionalString isMultiBuild extraBuildCommandsMulti}
   '';
