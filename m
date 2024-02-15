From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitbutler: init at 0.10.6
Date: Thu, 15 Feb 2024 20:36:41 +0000
Message-ID: <289131.patch.cea8b0046126@nixpkgs.nixlore.dev>
In-Reply-To: <289131@nixpkgs.nixlore.dev>
References: <289131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289131/commits/cea8b004612657a45220dea3685259b39b552dca
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler/package.nix | 71 +++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitbutler/package.nix

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
new file mode 100644
index 000000000000..5ef6470696ef
--- /dev/null
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -0,0 +1,71 @@
+{ stdenv
+, lib
+, fetchurl
+, wrapGAppsHook
+, dpkg
+, autoPatchelfHook
+, zlib
+, webkitgtk
+, gtk3
+, cairo
+, gdk-pixbuf
+, libsoup
+, glib
+, libappindicator
+, libayatana-appindicator
+}:
+let
+  version = "0.10.6";
+  build = "619";
+in
+stdenv.mkDerivation {
+  pname = "gitbutler";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://releases.gitbutler.com/releases/release/${version}-${build}/linux/x86_64/git-butler_${version}_amd64.deb";
+    hash = "sha256-3Nq1QVCHeP8RKaG0PFojtBXIBm+eRKlqqjc65HPWzGY=";
+  };
+
+  unpackCmd = ''
+    dpkg-deb -x $curSrc .
+  '';
+
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    zlib
+    webkitgtk
+    gtk3
+    cairo
+    gdk-pixbuf
+    libsoup
+    glib
+  ];
+
+  runtimeDependencies = [
+    libappindicator
+    libayatana-appindicator
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    cp  -dr . $out
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A Git client for simultaneous branches on top of your existing workflow";
+    homepage = "https://gitbutler.com/";
+    license = licenses.fsl-10-mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ bobvanderlinden ];
+    mainProgram = "git-butler";
+  };
+}
