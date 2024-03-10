From: "Tobi Oloke" <tobzdaman619@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mediasynclite: init at 0.4.2
Date: Sun, 10 Mar 2024 12:32:52 +0000
Message-ID: <294716.patch.2f43a630ec32@nixpkgs.nixlore.dev>
In-Reply-To: <294716@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716/commits/2f43a630ec32ffd173f724d787bbccbdac42d44f
X-GitHub-Login: tobz619
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Final package.nix

Strict deps + wrapGAppsHook3
---
 pkgs/by-name/me/mediasynclite/package.nix | 54 +++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/me/mediasynclite/package.nix

diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
new file mode 100644
index 000000000000..aed0f0c37a77
--- /dev/null
+++ b/pkgs/by-name/me/mediasynclite/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gtk3
+, glib
+, gsettings-desktop-schemas
+, pkg-config
+, curl
+, openssl
+, jansson
+, wrapGAppsHook3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mediasynclite";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "iBroadcastMediaServices";
+    repo = "MediaSyncLiteLinux";
+    rev = version;
+    hash = "sha256-mS2e6zZutSEAr5gCS58t0Nzg8dCJgn/yoFMmbgnIM2I=";
+    };
+
+  buildInputs = [
+   curl
+   openssl.dev
+   jansson
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+   gtk3
+   glib
+   gsettings-desktop-schemas
+   pkg-config
+   wrapGAppsHook3
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  postPatch = ''
+    substitute ./src/ibmsl.c ./src/ibmsl.c --subst-var out
+  '';
+
+  meta = with lib; {
+    description = "A Linux-native graphical uploader for iBroadcast";
+    downloadPage = "https://github.com/tobz619/MediaSyncLiteLinuxNix";
+    homepage = "https://github.com/iBroadcastMediaServices/MediaSyncLiteLinux";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ tobz619 ];
+  };
+}
