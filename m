From: "lcscosta" <lcscosta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] en-croissant: init at 0.7.1
Date: Fri, 01 Dec 2023 17:43:30 +0000
Message-ID: <271493.patch.bfe273b02ea4@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493/commits/bfe273b02ea43a750416ce5f932116df45ed11f9
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/en-croissant/default.nix | 46 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/games/en-croissant/default.nix

diff --git a/pkgs/games/en-croissant/default.nix b/pkgs/games/en-croissant/default.nix
new file mode 100644
index 000000000000..fcfd407d8615
--- /dev/null
+++ b/pkgs/games/en-croissant/default.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, dpkg
+, fetchurl
+, autoPatchelfHook
+, wrapGAppsHook
+, webkitgtk
+, libsoup
+, openssl_1_1
+}:
+
+stdenv.mkDerivation rec {
+  name = "en-croissant";
+  version = "0.7.1";
+
+  src = fetchurl {
+    url = "https://github.com/franciscoBSalgueiro/en-croissant/releases/download/v${version}/en-croissant_${version}_amd64.deb";
+    sha256 = "1lrl0pg0aihx87yqygfailbf9n9ra1l0a7zg40j36c92h8k0zmcb";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    openssl_1_1
+    libsoup
+    webkitgtk
+    wrapGAppsHook
+  ];
+
+  unpackCmd = "dpkg-deb -x $curSrc source";
+
+  installPhase = "mv usr $out";
+
+  meta = with lib; {
+    description = "A Modern Chess Database";
+    homepage = "https://github.com/franciscoBSalgueiro/en-croissant/";
+    maintainers = [ maintainers.lcscosta ];
+    license = licenses.mit;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = platforms.linux;
+    mainProgram = "en-croissant";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5404a77beab0..e41e8b125533 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37738,6 +37738,8 @@ with pkgs;
 
   EmptyEpsilon = callPackage ../games/empty-epsilon { };
 
+  en-croissant = callPackage ../games/en-croissant { };
+
   endgame-singularity = callPackage ../games/endgame-singularity { };
 
   endless-sky = callPackage ../games/endless-sky { };
