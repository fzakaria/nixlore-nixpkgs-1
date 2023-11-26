From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] cat9: migrate to by-name
Date: Sun, 26 Nov 2023 23:58:38 +0000
Message-ID: <270301.patch.36818353563f@nixpkgs.nixlore.dev>
In-Reply-To: <270301@nixpkgs.nixlore.dev>
References: <270301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270301/commits/36818353563fefdfcaefcf778565d105ee036361
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cat9/package.nix     | 37 ++++++++++++++++++++++++++++
 pkgs/desktops/arcan/cat9/default.nix | 37 ----------------------------
 2 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ca/cat9/package.nix
 delete mode 100644 pkgs/desktops/arcan/cat9/default.nix

diff --git a/pkgs/by-name/ca/cat9/package.nix b/pkgs/by-name/ca/cat9/package.nix
new file mode 100644
index 000000000000..7bc6005b0c65
--- /dev/null
+++ b/pkgs/by-name/ca/cat9/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cat9";
+  version = "unstable-2023-06-25";
+
+  src = fetchFromGitHub {
+    owner = "letoram";
+    repo = "cat9";
+    rev = "4d8a0c539a5c756acada96fd80e7eb3b9554ac05";
+    hash = "sha256-T3RPuldKTzHm0EdfdMOtHv9kcr9oE9YQgdzv/jjPPnc=";
+  };
+
+  dontConfigure = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p ${placeholder "out"}/share/arcan/appl/cat9
+    cp -a ./* ${placeholder "out"}/share/arcan/appl/cat9
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/letoram/cat9";
+    description = "A User shell for LASH";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/desktops/arcan/cat9/default.nix b/pkgs/desktops/arcan/cat9/default.nix
deleted file mode 100644
index 7bc6005b0c65..000000000000
--- a/pkgs/desktops/arcan/cat9/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "cat9";
-  version = "unstable-2023-06-25";
-
-  src = fetchFromGitHub {
-    owner = "letoram";
-    repo = "cat9";
-    rev = "4d8a0c539a5c756acada96fd80e7eb3b9554ac05";
-    hash = "sha256-T3RPuldKTzHm0EdfdMOtHv9kcr9oE9YQgdzv/jjPPnc=";
-  };
-
-  dontConfigure = true;
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p ${placeholder "out"}/share/arcan/appl/cat9
-    cp -a ./* ${placeholder "out"}/share/arcan/appl/cat9
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/letoram/cat9";
-    description = "A User shell for LASH";
-    license = licenses.unlicense;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.all;
-  };
-})
