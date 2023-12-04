From: "Gustavo Coutinho de Souza" <dev@onemoresuza.mailer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hareThirdParty.hare-json: move to `pkgs/development/hare-third-party`
Date: Mon, 04 Dec 2023 21:47:08 +0000
Message-ID: <272136.patch.494bd4255cfb@nixpkgs.nixlore.dev>
In-Reply-To: <272136@nixpkgs.nixlore.dev>
References: <272136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272136/commits/494bd4255cfb73592329aece20d678260f93e5fc
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hare-packages/hare-json/default.nix       | 39 -------------------
 .../hare-third-party/hare-json/default.nix    | 39 +++++++++++++++++++
 pkgs/top-level/hare-third-party.nix           |  4 +-
 3 files changed, 41 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/hare-packages/hare-json/default.nix
 create mode 100644 pkgs/development/hare-third-party/hare-json/default.nix

diff --git a/pkgs/development/hare-packages/hare-json/default.nix b/pkgs/development/hare-packages/hare-json/default.nix
deleted file mode 100644
index d9afdeadf7f0..000000000000
--- a/pkgs/development/hare-packages/hare-json/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, hare, harec, fetchFromSourcehut }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hare-json";
-  version = "unstable-2023-09-21";
-
-  src = fetchFromSourcehut {
-    owner = "~sircmpwn";
-    repo = "hare-json";
-    rev = "e24e5dceb8628ff569338e6c4fdba35a5017c5e2";
-    hash = "sha256-7QRieokqXarKwLfZynS8Rum9JV9hcxod00BWAUwwliM=";
-  };
-
-  nativeBuildInputs = [ hare ];
-
-  configurePhase = ''
-    runHook preConfigure
-
-    export HARECACHE="$NIX_BUILD_TOP/.harecache"
-    export BINOUT="$NIX_BUILD_TOP/.bin"
-
-    makeFlagsArray+=(
-      PREFIX="${builtins.placeholder "out"}"
-    )
-
-    runHook postConfigure
-  '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "https://git.sr.ht/~sircmpwn/hare-json/";
-    description = "This package provides JSON support for Hare";
-    license = with licenses; [ mpl20 ];
-    maintainers = with maintainers; [ starzation ];
-
-    inherit (harec.meta) platforms badPlatforms;
-  };
-})
diff --git a/pkgs/development/hare-third-party/hare-json/default.nix b/pkgs/development/hare-third-party/hare-json/default.nix
new file mode 100644
index 000000000000..d9afdeadf7f0
--- /dev/null
+++ b/pkgs/development/hare-third-party/hare-json/default.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, hare, harec, fetchFromSourcehut }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hare-json";
+  version = "unstable-2023-09-21";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "hare-json";
+    rev = "e24e5dceb8628ff569338e6c4fdba35a5017c5e2";
+    hash = "sha256-7QRieokqXarKwLfZynS8Rum9JV9hcxod00BWAUwwliM=";
+  };
+
+  nativeBuildInputs = [ hare ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HARECACHE="$NIX_BUILD_TOP/.harecache"
+    export BINOUT="$NIX_BUILD_TOP/.bin"
+
+    makeFlagsArray+=(
+      PREFIX="${builtins.placeholder "out"}"
+    )
+
+    runHook postConfigure
+  '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/hare-json/";
+    description = "This package provides JSON support for Hare";
+    license = with licenses; [ mpl20 ];
+    maintainers = with maintainers; [ starzation ];
+
+    inherit (harec.meta) platforms badPlatforms;
+  };
+})
diff --git a/pkgs/top-level/hare-third-party.nix b/pkgs/top-level/hare-third-party.nix
index 73ffbc0ea790..ac2dc254e50d 100644
--- a/pkgs/top-level/hare-third-party.nix
+++ b/pkgs/top-level/hare-third-party.nix
@@ -5,7 +5,7 @@ let
   inherit (self) callPackage;
 in
 {
-  hare-json = callPackage ../development/hare-packages/hare-json { };
 
-  hare-compress = callPackage ../development/hare-third-party/hare-compress {};
+  hare-compress = callPackage ../development/hare-third-party/hare-compress { };
+  hare-json = callPackage ../development/hare-third-party/hare-json { };
 })
