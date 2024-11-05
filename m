From: "Hadi" <hadilq.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: update jdk to 17
Date: Tue, 05 Nov 2024 21:55:00 +0000
Message-ID: <353914.patch.ded820fb0344@nixpkgs.nixlore.dev>
In-Reply-To: <353914@nixpkgs.nixlore.dev>
References: <353914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353914/commits/ded820fb0344e1a1e018aec7cdd2b5c9b1ec862b
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/cmdline-tools.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/cmdline-tools.nix b/pkgs/development/mobile/androidenv/cmdline-tools.nix
index 3c05fa8634c2..b2d89ed741b5 100644
--- a/pkgs/development/mobile/androidenv/cmdline-tools.nix
+++ b/pkgs/development/mobile/androidenv/cmdline-tools.nix
@@ -18,14 +18,14 @@ deployAndroidPackage {
     # Wrap all scripts that require JAVA_HOME
     find $ANDROID_SDK_ROOT/${package.path}/bin -maxdepth 1 -type f -executable | while read program; do
       if grep -q "JAVA_HOME" $program; then
-        wrapProgram $program  --prefix PATH : ${pkgs.jdk11}/bin \
+        wrapProgram $program  --prefix PATH : ${pkgs.jdk17}/bin \
           --prefix ANDROID_SDK_ROOT : $ANDROID_SDK_ROOT
       fi
     done
 
     # Wrap sdkmanager script
     wrapProgram $ANDROID_SDK_ROOT/${package.path}/bin/sdkmanager \
-      --prefix PATH : ${lib.makeBinPath [ pkgs.jdk11 ]} \
+      --prefix PATH : ${lib.makeBinPath [ pkgs.jdk17 ]} \
       --add-flags "--sdk_root=$ANDROID_SDK_ROOT"
 
     # Patch all script shebangs
