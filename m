From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] clerk: migrate to by-name
Date: Wed, 09 Oct 2024 02:08:17 +0000
Message-ID: <347387.patch.bcd149f7a57a@nixpkgs.nixlore.dev>
In-Reply-To: <347387@nixpkgs.nixlore.dev>
References: <347387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347387/commits/bcd149f7a57a9871cd5b9762e8262f912ee0e700
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/clerk/default.nix | 103 ----------------------
 pkgs/by-name/cl/clerk/package.nix         | 103 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 -
 3 files changed, 103 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/applications/audio/clerk/default.nix
 create mode 100644 pkgs/by-name/cl/clerk/package.nix

diff --git a/pkgs/applications/audio/clerk/default.nix b/pkgs/applications/audio/clerk/default.nix
deleted file mode 100644
index 2470e4c5369c..000000000000
--- a/pkgs/applications/audio/clerk/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fzf,
-  installShellFiles,
-  libnotify,
-  makeWrapper,
-  mpc,
-  perlPackages,
-  rofi,
-  stdenv,
-  tmux,
-  unstableGitUpdater,
-  util-linux,
-}:
-
-stdenv.mkDerivation {
-  pname = "clerk";
-  version = "4.0.5-unstable-2023-10-07";
-
-  src = fetchFromGitHub {
-    owner = "carnager";
-    repo = "clerk";
-    rev = "907138d8fc2b1709fb49d062d0b663a48eb210bd";
-    hash = "sha256-V2nDLq2ViC5Twve0EILBEYOdEavqgYB/TQq/T+ftfmk=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-
-  buildInputs = with perlPackages; [
-    perl
-    DataMessagePack
-    DataSectionSimple
-    ConfigSimple
-    TryTiny
-    IPCRun
-    HTTPDate
-    FileSlurper
-    ArrayUtils
-    NetMPD
-  ];
-
-  dontBuild = true;
-
-  strictDeps = true;
-
-  postPatch = ''
-    substituteInPlace clerk_rating_client.service \
-      --replace "/usr" "$out"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mv clerk.pl clerk
-    installBin clerk clerk_rating_client
-    install -D clerk_rating_client.service $out/lib/systemd/user/clerk_rating_client.service
-
-    runHook postInstall
-  '';
-
-  postFixup =
-    let
-      binPath = lib.makeBinPath [
-        fzf
-        libnotify
-        mpc
-        rofi
-        tmux
-        util-linux
-      ];
-    in
-    ''
-      pushd $out/bin
-      for f in clerk clerk_rating_client; do
-        wrapProgram $f \
-          --prefix PATH : "${binPath}" \
-          --set PERL5LIB $PERL5LIB
-      done
-      popd
-    '';
-
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/carnager/clerk.git";
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    homepage = "https://github.com/carnager/clerk";
-    description = "MPD client based on rofi/fzf";
-    license = lib.licenses.mit;
-    mainProgram = "clerk";
-    maintainers = with lib.maintainers; [
-      anderspapitto
-      rewine
-      AndersonTorres
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/cl/clerk/package.nix b/pkgs/by-name/cl/clerk/package.nix
new file mode 100644
index 000000000000..2470e4c5369c
--- /dev/null
+++ b/pkgs/by-name/cl/clerk/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  fetchFromGitHub,
+  fzf,
+  installShellFiles,
+  libnotify,
+  makeWrapper,
+  mpc,
+  perlPackages,
+  rofi,
+  stdenv,
+  tmux,
+  unstableGitUpdater,
+  util-linux,
+}:
+
+stdenv.mkDerivation {
+  pname = "clerk";
+  version = "4.0.5-unstable-2023-10-07";
+
+  src = fetchFromGitHub {
+    owner = "carnager";
+    repo = "clerk";
+    rev = "907138d8fc2b1709fb49d062d0b663a48eb210bd";
+    hash = "sha256-V2nDLq2ViC5Twve0EILBEYOdEavqgYB/TQq/T+ftfmk=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  buildInputs = with perlPackages; [
+    perl
+    DataMessagePack
+    DataSectionSimple
+    ConfigSimple
+    TryTiny
+    IPCRun
+    HTTPDate
+    FileSlurper
+    ArrayUtils
+    NetMPD
+  ];
+
+  dontBuild = true;
+
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace clerk_rating_client.service \
+      --replace "/usr" "$out"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mv clerk.pl clerk
+    installBin clerk clerk_rating_client
+    install -D clerk_rating_client.service $out/lib/systemd/user/clerk_rating_client.service
+
+    runHook postInstall
+  '';
+
+  postFixup =
+    let
+      binPath = lib.makeBinPath [
+        fzf
+        libnotify
+        mpc
+        rofi
+        tmux
+        util-linux
+      ];
+    in
+    ''
+      pushd $out/bin
+      for f in clerk clerk_rating_client; do
+        wrapProgram $f \
+          --prefix PATH : "${binPath}" \
+          --set PERL5LIB $PERL5LIB
+      done
+      popd
+    '';
+
+  passthru.updateScript = unstableGitUpdater {
+    url = "https://github.com/carnager/clerk.git";
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    homepage = "https://github.com/carnager/clerk";
+    description = "MPD client based on rofi/fzf";
+    license = lib.licenses.mit;
+    mainProgram = "clerk";
+    maintainers = with lib.maintainers; [
+      anderspapitto
+      rewine
+      AndersonTorres
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3f80d4f01ff..d3cc8a4ac564 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30934,8 +30934,6 @@ with pkgs;
 
   mpc-cli = mpc; # green-alias added 2024-10-14
 
-  clerk = callPackage ../applications/audio/clerk { };
-
   nbstripout = callPackage ../applications/version-management/nbstripout { };
 
   ncmpc = callPackage ../applications/audio/ncmpc { };
