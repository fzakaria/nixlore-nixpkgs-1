From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGraalvm: move files in $out to $out/share
Date: Thu, 03 Oct 2024 13:39:51 +0000
Message-ID: <346174.patch.023bdebe7756@nixpkgs.nixlore.dev>
In-Reply-To: <346174@nixpkgs.nixlore.dev>
References: <346174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346174/commits/023bdebe7756c19ae46cced7ff0d4b3feee0ab3a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like $out/LICENSE.txt since this is generally a bad idea and can cause
conflicts with other packages.

Fixes #345907.
---
 .../compilers/graalvm/community-edition/buildGraalvm.nix    | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index 04f45c1ccddf..d360da5dfa6c 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -124,6 +124,12 @@ let
       # jni.h expects jni_md.h to be in the header search path.
       ln -sf $out/include/linux/*_md.h $out/include/
 
+      mkdir -p $out/share
+      # move files in $out like LICENSE.txt
+      find $out/ -maxdepth 1 -type f -exec mv {} $out/share \;
+      # symbolic link to $out/lib/svm/LICENSE_NATIVEIMAGE.txt
+      rm -f $out/LICENSE_NATIVEIMAGE.txt
+
       # copy-paste openjdk's preFixup
       # Set JAVA_HOME automatically.
       mkdir -p $out/nix-support
