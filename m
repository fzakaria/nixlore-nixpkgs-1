From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] mpc: migrate to by-name
Date: Wed, 09 Oct 2024 02:08:13 +0000
Message-ID: <347387.patch.791efe72af65@nixpkgs.nixlore.dev>
In-Reply-To: <347387@nixpkgs.nixlore.dev>
References: <347387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347387/commits/791efe72af651b8940efd43c60e0e0cbfb7480da
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And green-alias mpc-cli.
---
 pkgs/applications/audio/mpc/default.nix | 63 -------------------------
 pkgs/by-name/mp/mpc/package.nix         | 63 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 64 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/audio/mpc/default.nix
 create mode 100644 pkgs/by-name/mp/mpc/package.nix

diff --git a/pkgs/applications/audio/mpc/default.nix b/pkgs/applications/audio/mpc/default.nix
deleted file mode 100644
index 4b5403df4ae4..000000000000
--- a/pkgs/applications/audio/mpc/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, installShellFiles
-, libiconv
-, libmpdclient
-, meson
-, ninja
-, pkg-config
-, python3Packages
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mpc";
-  version = "0.34";
-
-  src = fetchFromGitHub {
-    owner = "MusicPlayerDaemon";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-2FjYBfak0IjibuU+CNQ0y9Ei8hTZhynS/BK2DNerhVw=";
-  };
-
-  patches = [
-    # fix the build with meson 0.60 (https://github.com/MusicPlayerDaemon/mpc/pull/76)
-    (fetchpatch {
-      url = "https://github.com/MusicPlayerDaemon/mpc/commit/b656ca4b6c2a0d5b6cebd7f7daa679352f664e0e.patch";
-      sha256 = "sha256-fjjSlCKxgkz7Em08CaK7+JAzl8YTzLcpGGMz2HJlsVw=";
-    })
-  ];
-
-  buildInputs = [
-    libmpdclient
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    meson
-    ninja
-    pkg-config
-    python3Packages.sphinx
-  ];
-
-  postInstall = ''
-    installShellCompletion --cmd mpc --bash $out/share/doc/mpc/contrib/mpc-completion.bash
-  '';
-
-  postFixup = ''
-    rm $out/share/doc/mpc/contrib/mpc-completion.bash
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.musicpd.org/clients/mpc/";
-    description = "Minimalist command line interface to MPD";
-    changelog = "https://raw.githubusercontent.com/MusicPlayerDaemon/mpc/v${version}/NEWS";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = with platforms; unix;
-    mainProgram = "mpc";
-  };
-}
diff --git a/pkgs/by-name/mp/mpc/package.nix b/pkgs/by-name/mp/mpc/package.nix
new file mode 100644
index 000000000000..4b5403df4ae4
--- /dev/null
+++ b/pkgs/by-name/mp/mpc/package.nix
@@ -0,0 +1,63 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, installShellFiles
+, libiconv
+, libmpdclient
+, meson
+, ninja
+, pkg-config
+, python3Packages
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mpc";
+  version = "0.34";
+
+  src = fetchFromGitHub {
+    owner = "MusicPlayerDaemon";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-2FjYBfak0IjibuU+CNQ0y9Ei8hTZhynS/BK2DNerhVw=";
+  };
+
+  patches = [
+    # fix the build with meson 0.60 (https://github.com/MusicPlayerDaemon/mpc/pull/76)
+    (fetchpatch {
+      url = "https://github.com/MusicPlayerDaemon/mpc/commit/b656ca4b6c2a0d5b6cebd7f7daa679352f664e0e.patch";
+      sha256 = "sha256-fjjSlCKxgkz7Em08CaK7+JAzl8YTzLcpGGMz2HJlsVw=";
+    })
+  ];
+
+  buildInputs = [
+    libmpdclient
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    meson
+    ninja
+    pkg-config
+    python3Packages.sphinx
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd mpc --bash $out/share/doc/mpc/contrib/mpc-completion.bash
+  '';
+
+  postFixup = ''
+    rm $out/share/doc/mpc/contrib/mpc-completion.bash
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.musicpd.org/clients/mpc/";
+    description = "Minimalist command line interface to MPD";
+    changelog = "https://raw.githubusercontent.com/MusicPlayerDaemon/mpc/v${version}/NEWS";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = with platforms; unix;
+    mainProgram = "mpc";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 572ae28bd2c3..f3f80d4f01ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30932,7 +30932,7 @@ with pkgs;
     withConplay = false;
   };
 
-  mpc-cli = callPackage ../applications/audio/mpc { };
+  mpc-cli = mpc; # green-alias added 2024-10-14
 
   clerk = callPackage ../applications/audio/clerk { };
 
