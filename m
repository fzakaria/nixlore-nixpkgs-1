From: =?utf-8?q?R=C3=A9mi_Dupr=C3=A9?= <remi@dupre.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dstask: add shell completion support
Date: Sat, 08 Mar 2025 21:15:09 +0000
Message-ID: <388299.patch.ab4f6c308310@nixpkgs.nixlore.dev>
In-Reply-To: <388299@nixpkgs.nixlore.dev>
References: <388299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388299/commits/ab4f6c308310c5aca1cc1f1065385d2139db96b1
X-GitHub-Login: remi-dupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dstask/package.nix | 36 +++++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
index a24af94d4308..fbe139309760 100644
--- a/pkgs/by-name/ds/dstask/package.nix
+++ b/pkgs/by-name/ds/dstask/package.nix
@@ -1,18 +1,29 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  gitMinimal,
+  installShellFiles,
 }:
 
 buildGoModule rec {
   pname = "dstask";
   version = "0.26";
 
+  nativeBuildInputs = [
+    installShellFiles
+    # Git is required to run basic dstask commands, even for generating basic
+    # completion scripts. It should be removed on next release because
+    # https://github.com/naggie/dstask/pull/197 was merged.
+    gitMinimal
+  ];
+
   src = fetchFromGitHub {
     owner = "naggie";
-    repo = "dstask";
-    rev = "v${version}";
-    sha256 = "sha256-xZFQQDK+yGAv4IbuNe2dvNa3GDASeJY2mOYw94goAIM=";
+    repo = pname;
+    tag = version;
+    hash = "sha256-bepG8QuOJnV2j1AWNSmfExx+Kpg0TIIhhuS54kftbQc=";
   };
 
   # Set vendorHash to null because dstask vendors its dependencies (meaning
@@ -24,6 +35,25 @@ buildGoModule rec {
 
   doCheck = false;
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # /!\ The convoluted workarrounds below will not be required anymore for
+    # the next release as a fixed has been merged upstream :
+    # https://github.com/naggie/dstask/pull/197
+
+    # dstask requires that data is initialized, so we create an empty database:
+    # https://github.com/naggie/dstask/issues/196
+    export DSTASK_GIT_REPO=/tmp/.dstask
+
+    # piping the output skips user validation (y/n) for the creation of the
+    # database.
+    $out/bin/dstask | cat
+
+    installShellCompletion --cmd dstask \
+      --bash <($out/bin/dstask bash-completion) \
+      --fish <($out/bin/dstask fish-completion) \
+      --zsh <($out/bin/dstask zsh-completion)
+  '';
+
   # The ldflags reduce the executable size by stripping some debug stuff.
   # The other variables are set so that the output of dstask version shows the
   # git ref and the release version from github.
