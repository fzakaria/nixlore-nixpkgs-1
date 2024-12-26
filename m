From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] noi: init at 0.4.0
Date: Thu, 26 Dec 2024 04:50:26 +0000
Message-ID: <368250.patch.53ebe249078b@nixpkgs.nixlore.dev>
In-Reply-To: <368250@nixpkgs.nixlore.dev>
References: <368250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368250/commits/53ebe249078bc9cb9655bb5d4e0853ce287aa384
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noi/package.nix | 41 +++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/no/noi/package.nix

diff --git a/pkgs/by-name/no/noi/package.nix b/pkgs/by-name/no/noi/package.nix
new file mode 100644
index 000000000000..67502e828ce9
--- /dev/null
+++ b/pkgs/by-name/no/noi/package.nix
@@ -0,0 +1,41 @@
+{
+ lib,
+ appimageTools,
+ fetchurl
+}:
+let
+  pname = "noi";
+  version = "0.4.0";
+  src = fetchurl {
+    url = "https://github.com/lencx/Noi/releases/download/v${version}/Noi_linux_${version}.Appimage";
+    hash = "sha256-ZwI1MpEoQn48zaan/GB7St6b15jtPHjwoUfD6bPkA3A=";
+  };
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in appimageTools.wrapType2 {
+  inherit pname version src;
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    cat > $out/share/applications/noi.desktop <<EOL
+    [Desktop Entry]
+    Version=1.5
+    Type=Application
+    Name=Noi
+    Icon=noi
+    Exec=noi %U
+    X-AppImage-Name=noi
+    X-AppImage-Version=${version}
+    X-AppImage-Arch=x86_64
+    EOL
+    chmod +x $out/share/applications/noi.desktop
+    install -D ${appimageContents}/usr/lib/noi/resources/icons/icon.png $out/share/icons/hicolor/256x256/apps/noi.png
+  '';
+  meta = {
+    description = "Power Your World with AI - Explore, Extend, Empower.";
+    homepage = "https://noi.nofwl.com";
+    maintainers = with lib.maintainers; [ darwincereska ];
+    license = lib.licenses.unfree;
+    mainProgram = "noi";
+  };
+}
