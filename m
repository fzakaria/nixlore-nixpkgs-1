From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mpvc: migrate to by-name
Date: Mon, 05 Feb 2024 23:35:58 +0000
Message-ID: <286590.patch.00c522b86bb7@nixpkgs.nixlore.dev>
In-Reply-To: <286590@nixpkgs.nixlore.dev>
References: <286590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286590/commits/00c522b86bb73fffda1c7f4e1fba7cd7eb529e6b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mpvc/default.nix | 32 -------------------------
 pkgs/by-name/mp/mpvc/package.nix        | 32 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/misc/mpvc/default.nix
 create mode 100644 pkgs/by-name/mp/mpvc/package.nix

diff --git a/pkgs/applications/misc/mpvc/default.nix b/pkgs/applications/misc/mpvc/default.nix
deleted file mode 100644
index 5182b53faa9a..000000000000
--- a/pkgs/applications/misc/mpvc/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, socat, fetchFromGitHub, makeWrapper }:
-
-stdenv.mkDerivation rec {
-  pname = "mpvc";
-  version = "1.3";
-
-  src = fetchFromGitHub {
-    owner = "lwilletts";
-    repo = "mpvc";
-    rev = version;
-    sha256 = "sha256-wPETEG0BtNBEj3ZyP70byLzIP+NMUKbnjQ+kdvrvK3s=";
-  };
-
-  makeFlags = [ "PREFIX=$(out)" ];
-  installFlags = [ "PREFIX=$(out)" ];
-
-  postInstall = ''
-    wrapProgram $out/bin/mpvc --prefix PATH : "${socat}/bin/"
-  '';
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ socat ];
-
-  meta = with lib; {
-    description = "Mpc-like control interface for mpv";
-    mainProgram = "mpvc";
-    homepage = "https://github.com/lwilletts/mpvc";
-    license = licenses.mit;
-    maintainers = [ maintainers.neeasade ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/mp/mpvc/package.nix b/pkgs/by-name/mp/mpvc/package.nix
new file mode 100644
index 000000000000..5182b53faa9a
--- /dev/null
+++ b/pkgs/by-name/mp/mpvc/package.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, socat, fetchFromGitHub, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "mpvc";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "lwilletts";
+    repo = "mpvc";
+    rev = version;
+    sha256 = "sha256-wPETEG0BtNBEj3ZyP70byLzIP+NMUKbnjQ+kdvrvK3s=";
+  };
+
+  makeFlags = [ "PREFIX=$(out)" ];
+  installFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/mpvc --prefix PATH : "${socat}/bin/"
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ socat ];
+
+  meta = with lib; {
+    description = "Mpc-like control interface for mpv";
+    mainProgram = "mpvc";
+    homepage = "https://github.com/lwilletts/mpvc";
+    license = licenses.mit;
+    maintainers = [ maintainers.neeasade ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5a285502f32..a5e737ec9311 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39962,8 +39962,6 @@ with pkgs;
 
   mg = callPackage ../applications/editors/mg { };
 
-  mpvc = callPackage ../applications/misc/mpvc { };
-
   # Overriding does not work when using callPackage on discord using import instead. (https://github.com/NixOS/nixpkgs/pull/179906)
   discord = import ../applications/networking/instant-messengers/discord {
     inherit lib stdenv;
