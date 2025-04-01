From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] eclipses: retire scala SDK
Date: Tue, 01 Apr 2025 17:52:16 +0000
Message-ID: <395242.patch.b02032e10e70@nixpkgs.nixlore.dev>
In-Reply-To: <395242@nixpkgs.nixlore.dev>
References: <395242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395242/commits/b02032e10e7074c24e1f1ae8fc90207b46fc1fd6
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is almost eight years out of date, no longer published by
upstream, and impedes the creation of an automated update script.
---
 pkgs/applications/editors/eclipse/default.nix | 23 -------------------
 1 file changed, 23 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 4319728e258b..2db9b320b63f 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -150,29 +150,6 @@ rec {
     };
   };
 
-  ### Eclipse Scala SDK
-
-  eclipse-scala-sdk =
-    (buildEclipseUnversioned.override
-      {
-        jdk = jdk8;
-        gtk = gtk2;
-      }
-      {
-        name = "eclipse-scala-sdk-4.7.0";
-        description = "Eclipse IDE for Scala Developers";
-        productVersion = "4.7";
-        src = fetchurl {
-          url = "https://downloads.typesafe.com/scalaide-pack/4.7.0-vfinal-oxygen-212-20170929/scala-SDK-4.7.0-vfinal-2.12-linux.gtk.x86_64.tar.gz";
-          sha256 = "1n5w2a7mh9ajv6fxcas1gpgwb04pdxbr9v5dzr67gsz5bhahq4ya";
-        };
-      }
-    ).overrideAttrs
-      (oa: {
-        # Only download for x86_64
-        meta.platforms = [ "x86_64-linux" ];
-      });
-
   ### Eclipse SDK
 
   eclipse-sdk = buildEclipse {
