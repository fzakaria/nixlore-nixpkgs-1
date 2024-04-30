From: "Hannes" <33062605+HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] flutter: working offline repo
Date: Tue, 30 Apr 2024 12:45:55 +0000
Message-ID: <307983.patch.6782c1447374@nixpkgs.nixlore.dev>
In-Reply-To: <307983@nixpkgs.nixlore.dev>
References: <307983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307983/commits/6782c144737490d3f70c83ebc3ac24096a8a3b7b
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 8ecf2441a328..ee9a8e8a6ec7 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -223,11 +223,14 @@ let
 
       ];
 
-      #TODO: make gladlew now, that we already fetched the zip file, so it doesnt try to download anything
+      #TODO: make gladlew know, that we already fetched the zip file, so it doesnt try to download anything
       configurePhase = ''
         runHook preConfigure
         mkdir -p android/gradle/wrapper/dists/
         cp -r ${gradlezip} android/gradle/wrapper/dists/
+        GRADLEDISTZIPNAME=$(basename ${gradlezip})
+        echo "distributionUrl=dists/$GRADLEDISTZIPNAME" >> android/gradle/wrapper/gradle-wrapper.properties
+        cat android/gradle/wrapper/gradle-wrapper.properties
         runHook postConfigure
       '';
 
