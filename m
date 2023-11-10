From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] mommy: migrate to by-name
Date: Fri, 10 Nov 2023 11:56:56 +0000
Message-ID: <266653.patch.2a5f066340ff@nixpkgs.nixlore.dev>
In-Reply-To: <266653@nixpkgs.nixlore.dev>
References: <266653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266653/commits/2a5f066340ff2fef413720982e2751fe31f174a8
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mommy/package.nix | 58 +++++++++++++++++++++++++++++++
 pkgs/tools/misc/mommy/default.nix | 58 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/mo/mommy/package.nix
 delete mode 100644 pkgs/tools/misc/mommy/default.nix

diff --git a/pkgs/by-name/mo/mommy/package.nix b/pkgs/by-name/mo/mommy/package.nix
new file mode 100644
index 000000000000..24e83eef6d09
--- /dev/null
+++ b/pkgs/by-name/mo/mommy/package.nix
@@ -0,0 +1,58 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, writeText
+, shellspec
+, fetchpatch
+  # usage:
+  # pkgs.mommy.override {
+  #  mommySettings.sweetie = "catgirl";
+  # }
+  #
+  # $ mommy
+  # who's my good catgirl~
+, mommySettings ? null
+}:
+
+let
+  variables = lib.mapAttrs'
+    (name: value: lib.nameValuePair "MOMMY_${lib.toUpper name}" value)
+    mommySettings;
+  configFile = writeText "mommy-config" (lib.toShellVars variables);
+in
+stdenv.mkDerivation rec {
+  pname = "mommy";
+  version = "1.2.4";
+
+  src = fetchFromGitHub {
+    owner = "FWDekker";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-SqWhbhQeRUO0cD9Fv/nwKjTI3F0Sg2VhFZtrbyA9Wb4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  nativeCheckInputs = [ shellspec ];
+  installFlags = [ "prefix=$(out)" ];
+
+  doCheck = true;
+  checkTarget = "test/unit";
+
+  postInstall = ''
+    ${lib.optionalString (mommySettings != null) ''
+      wrapProgram $out/bin/mommy \
+        --set-default MOMMY_OPT_CONFIG_FILE "${configFile}"
+    ''}
+  '';
+
+  meta = with lib; {
+    description = "mommy's here to support you, in any shell, on any system~ ❤️";
+    homepage = "https://github.com/FWDekker/mommy";
+    changelog = "https://github.com/FWDekker/mommy/blob/v${version}/CHANGELOG.md";
+    license = licenses.unlicense;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ckie ];
+    mainProgram = "mommy";
+  };
+}
diff --git a/pkgs/tools/misc/mommy/default.nix b/pkgs/tools/misc/mommy/default.nix
deleted file mode 100644
index 24e83eef6d09..000000000000
--- a/pkgs/tools/misc/mommy/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, makeWrapper
-, writeText
-, shellspec
-, fetchpatch
-  # usage:
-  # pkgs.mommy.override {
-  #  mommySettings.sweetie = "catgirl";
-  # }
-  #
-  # $ mommy
-  # who's my good catgirl~
-, mommySettings ? null
-}:
-
-let
-  variables = lib.mapAttrs'
-    (name: value: lib.nameValuePair "MOMMY_${lib.toUpper name}" value)
-    mommySettings;
-  configFile = writeText "mommy-config" (lib.toShellVars variables);
-in
-stdenv.mkDerivation rec {
-  pname = "mommy";
-  version = "1.2.4";
-
-  src = fetchFromGitHub {
-    owner = "FWDekker";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-SqWhbhQeRUO0cD9Fv/nwKjTI3F0Sg2VhFZtrbyA9Wb4=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  nativeCheckInputs = [ shellspec ];
-  installFlags = [ "prefix=$(out)" ];
-
-  doCheck = true;
-  checkTarget = "test/unit";
-
-  postInstall = ''
-    ${lib.optionalString (mommySettings != null) ''
-      wrapProgram $out/bin/mommy \
-        --set-default MOMMY_OPT_CONFIG_FILE "${configFile}"
-    ''}
-  '';
-
-  meta = with lib; {
-    description = "mommy's here to support you, in any shell, on any system~ ❤️";
-    homepage = "https://github.com/FWDekker/mommy";
-    changelog = "https://github.com/FWDekker/mommy/blob/v${version}/CHANGELOG.md";
-    license = licenses.unlicense;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ ckie ];
-    mainProgram = "mommy";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e848b866608..81e8022e76f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19655,8 +19655,6 @@ with pkgs;
     '';
   };
 
-  mommy = callPackage ../tools/misc/mommy { };
-
   moon = callPackage ../development/tools/build-managers/moon/default.nix { };
 
   msgpack-tools = callPackage ../development/tools/msgpack-tools { };
