From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onyx: init at 20240928
Date: Sun, 26 Jan 2025 02:30:15 +0000
Message-ID: <376871.patch.2404f4e738da@nixpkgs.nixlore.dev>
In-Reply-To: <376871@nixpkgs.nixlore.dev>
References: <376871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376871/commits/2404f4e738dae0c84bafc2d32bbf8c720fd7385d
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onyx/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/on/onyx/package.nix

diff --git a/pkgs/by-name/on/onyx/package.nix b/pkgs/by-name/on/onyx/package.nix
new file mode 100644
index 000000000000..489c340f812c
--- /dev/null
+++ b/pkgs/by-name/on/onyx/package.nix
@@ -0,0 +1,31 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+}:
+let
+  pname = "onyx";
+  version = "20240928";
+  src = fetchurl {
+    url = "https://github.com/mtolly/onyx/releases/download/${version}/${pname}-${version}-linux-x64.AppImage";
+    hash = "sha256-tK3Npd92L4SkfAc+eyyhkfiKWvNQcMVlNSSgE/jG6Uo=";
+  };
+  appimageContents = appimageTools.extract { inherit pname version src; };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with lib; {
+    description = "Convert songs between Clone Hero, Rock Band, and Guitar Hero";
+    homepage = "https://github.com/mtolly/onyx";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ appsforartists ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
