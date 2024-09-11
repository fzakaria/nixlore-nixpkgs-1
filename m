From: "Syed Ahkam" <smahkam57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaak: init at 2024.12.1
Date: Wed, 11 Sep 2024 21:13:05 +0000
Message-ID: <341253.patch.546d81fb0518@nixpkgs.nixlore.dev>
In-Reply-To: <341253@nixpkgs.nixlore.dev>
References: <341253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341253/commits/546d81fb05189d4ab45835110a0ef2464aad5601
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaak/package.nix | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ya/yaak/package.nix

diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
new file mode 100644
index 000000000000..7da68bf68c66
--- /dev/null
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -0,0 +1,53 @@
+{
+  appimageTools,
+  hostPlatform,
+  fetchurl,
+  lib,
+}:
+
+let
+  pname = "yaak";
+  version = "2024.12.1";
+
+  source =
+    {
+      x86_64-linux = {
+        name = "${pname}_${version}_amd64";
+        hash = "sha256-23yG60O8oxO3kWf4ZM0b8MXU+Dh3K3eQ2Mn7p7aX+DM=";
+      };
+    }
+    .${hostPlatform.system} or (throw "${hostPlatform.system} is unsupported.");
+in
+appimageTools.wrapType2 rec {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://github.com/mountain-loop/yaak/releases/download/v${version}/${source.name}.AppImage";
+    inherit (source) hash;
+  };
+
+  contents = appimageTools.extract {
+    inherit pname version src;
+    postExtract = ''
+      substituteInPlace $out/yaak.desktop --replace-fail 'yaak-app' 'yaak'
+    '';
+  };
+
+  extraInstallCommands = ''
+    install -Dm444 ${contents}/yaak.desktop $out/share/applications/yaak.desktop
+
+    for size in "32x32" "128x128" "256x256@2"; do
+      install -Dm444 ${contents}/usr/share/icons/hicolor/$size/apps/yaak-app.png $out/share/icons/hicolor/$size/apps/yaak.png
+    done
+  '';
+
+  meta = {
+    description = "Desktop API client for organizing and executing REST, GraphQL, and gRPC requests";
+    homepage = "https://yaak.app/";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ syedahkam ];
+    mainProgram = "yaak";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
