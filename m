From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin: init at 129.0.2.1
Date: Fri, 30 Aug 2024 20:14:12 +0000
Message-ID: <338466.patch.6d3fa00589dc@nixpkgs.nixlore.dev>
In-Reply-To: <338466@nixpkgs.nixlore.dev>
References: <338466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338466/commits/6d3fa00589dc8d7233591d0aba7b6bb82dbe7cf0
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/li/librewolf-bin/package.nix

diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
new file mode 100644
index 000000000000..29a17a3bc46a
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-bin/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "librewolf-bin";
+  upstreamVersion = "129.0.2-1";
+  version = lib.replaceStrings [ "-" ] [ "." ] upstreamVersion;
+  src = fetchurl {
+    url = "https://gitlab.com/api/v4/projects/24386000/packages/generic/librewolf/${upstreamVersion}/LibreWolf.x86_64.AppImage";
+    hash = "sha256-h4SZnI2BwCSsLADYIxTXu82Jyst1hqYGHt54MnluLss=";
+  };
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    mv $out/bin/{${pname},librewolf}
+    install -Dm444 ${appimageContents}/io.gitlab.LibreWolf.desktop -t $out/share/applications
+    install -Dm444 ${appimageContents}/librewolf.png -t $out/share/pixmaps
+  '';
+
+  meta = {
+    description = "Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
+    homepage = "https://librewolf.net";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "librewolf";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
