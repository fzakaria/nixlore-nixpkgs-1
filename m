From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] femtolisp: rename to streetlisp
Date: Wed, 28 May 2025 18:49:49 +0000
Message-ID: <411840.patch.c5e120fa5213@nixpkgs.nixlore.dev>
In-Reply-To: <411840@nixpkgs.nixlore.dev>
References: <411840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411840/commits/c5e120fa5213b9952f4ba1b56edef5cad275574f
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/femtolisp/package.nix  | 45 ----------------------
 pkgs/by-name/st/streetlisp/package.nix | 53 ++++++++++++++++++++++++++
 2 files changed, 53 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/fe/femtolisp/package.nix
 create mode 100644 pkgs/by-name/st/streetlisp/package.nix

diff --git a/pkgs/by-name/fe/femtolisp/package.nix b/pkgs/by-name/fe/femtolisp/package.nix
deleted file mode 100644
index a565921eeb95..000000000000
--- a/pkgs/by-name/fe/femtolisp/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromSourcehut,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "femtolisp";
-  version = "0-unstable-2024-06-18";
-
-  src = fetchFromSourcehut {
-    owner = "~ft";
-    repo = "femtolisp";
-    rev = "ee58f398fec62d3096b0e01da51a3969ed37a32d";
-    hash = "sha256-pfPD9TNLmrqhvJS/aVVmziMVApsiU5v1nAMqU+Kduzw=";
-  };
-
-  strictDeps = true;
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 -t $out/bin/ flisp
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Compact interpreter for a minimal lisp/scheme dialect";
-    homepage = "https://git.sr.ht/~ft/femtolisp";
-    license = with lib.licenses; [
-      mit
-      bsd3
-    ];
-    maintainers = with lib.maintainers; [ moody ];
-    broken = stdenv.hostPlatform.isDarwin;
-    platforms = lib.platforms.unix;
-    mainProgram = "flisp";
-  };
-}
diff --git a/pkgs/by-name/st/streetlisp/package.nix b/pkgs/by-name/st/streetlisp/package.nix
new file mode 100644
index 000000000000..cfab145f1d1a
--- /dev/null
+++ b/pkgs/by-name/st/streetlisp/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  meson,
+  ninja,
+  fetchFromSourcehut,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "streetlisp";
+  version = "0-unstable-2025-05-29";
+
+  src = fetchFromSourcehut {
+    owner = "~ft";
+    repo = "sl";
+    rev = "13d367cd8a7b309afc4cffe555b9928d121083d4";
+    hash = "sha256-0apaddT03UX3znFIVjsNxcOZG7RE9q5T/+HtHTT6rgQ=";
+  };
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin/ sl
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Compact interpreter for a minimal lisp/scheme dialect";
+    homepage = "https://sr.ht/~ft/StreetLISP";
+    license = with lib.licenses; [
+      mit
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [
+      qbit
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "sl";
+  };
+}
