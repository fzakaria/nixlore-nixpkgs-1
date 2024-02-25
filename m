From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoho-mail: init
Date: Sun, 25 Feb 2024 23:17:42 +0000
Message-ID: <291451.patch.3581a17928b0@nixpkgs.nixlore.dev>
In-Reply-To: <291451@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451/commits/3581a17928b093f4b26a91e74263cc64dedf848e
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoho-mail/package.nix | 70 +++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/zo/zoho-mail/package.nix

diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
new file mode 100644
index 000000000000..2771cd5d638d
--- /dev/null
+++ b/pkgs/by-name/zo/zoho-mail/package.nix
@@ -0,0 +1,70 @@
+{ lib
+, stdenv
+, fetchurl
+, autoPatchelfHook
+, dpkg
+, ffmpeg_5-full
+, glib
+, gtk3
+, wrapGAppsHook
+, nss
+, xdg-utils
+, nspr
+, mesa
+, systemd
+, libglvnd
+, libGL
+, libGLU
+}:
+stdenv.mkDerivation rec  {
+  pname = "zoho-mail";
+  version = "1.6.1";
+
+  src = fetchurl {
+    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-installer-x64-v${version}.deb";
+    hash = "sha256-+c5RyymxeL0vppQpA+zceIlQ8336TLhmFgdgINTAQaY=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook ];
+
+	dontWrapGApps = true;
+
+  buildInputs = [
+    dpkg
+    ffmpeg_5-full
+    glib
+    gtk3
+    nss
+    xdg-utils
+    nspr
+    mesa
+    libglvnd
+    libGL
+    libGLU
+	];
+
+
+	runtimeDependencies = buildInputs ++ [systemd];
+
+	dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+		mkdir -p $out/bin/
+		dpkg -x $src $out/bin/
+    cd $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "CAD for artists";
+    homepage = "https://www.plasticity.xyz";
+    # license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ imadnyc ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
+
