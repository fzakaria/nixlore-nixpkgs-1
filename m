From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hoppscotch: init at 23.12.1
Date: Thu, 16 Nov 2023 10:03:43 +0000
Message-ID: <267858.patch.29e79dcfc298@nixpkgs.nixlore.dev>
In-Reply-To: <267858@nixpkgs.nixlore.dev>
References: <267858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267858/commits/29e79dcfc2987e3415cd0108c2e1f92c52fe8365
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hoppscotch/package.nix | 56 ++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ho/hoppscotch/package.nix

diff --git a/pkgs/by-name/ho/hoppscotch/package.nix b/pkgs/by-name/ho/hoppscotch/package.nix
new file mode 100644
index 000000000000..f133ea4d9517
--- /dev/null
+++ b/pkgs/by-name/ho/hoppscotch/package.nix
@@ -0,0 +1,56 @@
+{ appimageTools
+, fetchurl
+, lib
+, makeDesktopItem
+}:
+
+let
+  name = "hoppscotch";
+  version = "23.12.1";
+
+  desktopItem = makeDesktopItem {
+    categories = [ "Development" ];
+    desktopName = "Hoppscotch";
+    exec = "hoppscotch";
+    icon = name;
+    name = name;
+  };
+
+  icon = fetchurl {
+    url = "https://raw.githubusercontent.com/hoppscotch/hoppscotch/20${version}/packages/hoppscotch-common/public/logo.svg";
+    hash = "sha256-Njbc+RTKSOziXo0H2Mv7RyNI5CLZNkJLUr/PatyrK9E=";
+  };
+in
+appimageTools.wrapType1 {
+  inherit name version;
+
+  src = fetchurl {
+    url = "https://github.com/hoppscotch/releases/releases/download/v${version}-1/Hoppscotch_linux_x64.AppImage";
+    hash = "sha256-lIfBmdyFRb+akkQkomfAyVLZnN10YoZXw/NJpNgk1/I=";
+  };
+
+  extraInstallCommands = ''
+    install -D ${icon} $out/share/icons/hicolor/scalable/apps/${name}.svg
+
+    mkdir -p $out/share/applications
+    cp -r ${desktopItem} $out/share/applications/${name}.desktop
+  '';
+
+  meta = with lib; {
+    description = "👽 Open-source API development ecosystem";
+    longDescription = ''
+      Hoppscotch is a lightweight, web-based API development suite. It was built
+      from the ground up with ease of use and accessibility in mind providing
+      all the functionality needed for API developers with minimalist,
+      unobtrusive UI.
+    '';
+    homepage = "https://hoppscotch.com";
+    downloadPage = "https://hoppscotch.com/downloads";
+    changelog = "https://hoppscotch.com/changelog";
+    license = licenses.mit;
+    maintainers = with maintainers; [ getpsyched ];
+    mainProgram = "hoppscotch";
+    platforms = platforms.linux;
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+  };
+}
