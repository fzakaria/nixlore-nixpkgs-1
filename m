From: =?utf-8?q?Martin_L=C3=B6per?= <martin.loeper@nesto-software.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: prevent download of unpatched jetbrains jdk
Date: Wed, 19 Jun 2024 12:26:14 +0000
Message-ID: <321012.patch.79df5368f862@nixpkgs.nixlore.dev>
In-Reply-To: <321012@nixpkgs.nixlore.dev>
References: <321012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321012/commits/79df5368f862204e46498870963493b226f6ab32
X-GitHub-Login: MartinLoeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
index ca70c4e4cec5..1effb9def007 100644
--- a/pkgs/applications/editors/jetbrains/bin/linux.nix
+++ b/pkgs/applications/editors/jetbrains/bin/linux.nix
@@ -110,7 +110,7 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
       --set-default JDK_HOME "$jdk" \
       --set-default ANDROID_JAVA_HOME "$jdk" \
       --set-default JAVA_HOME "$jdk" \
-      --set-default JETBRAINSCLIENT_JDK "$jdk" \
+      --set-default JETBRAINS_CLIENT_JDK "$jdk" \
       --set-default ${hiName}_JDK "$jdk" \
       --set-default ${hiName}_VM_OPTIONS ${vmoptsFile}
 
