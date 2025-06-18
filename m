From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioq3-shareware: init
Date: Wed, 18 Jun 2025 09:56:22 +0000
Message-ID: <417792.patch.ac370e2cb75a@nixpkgs.nixlore.dev>
In-Reply-To: <417792@nixpkgs.nixlore.dev>
References: <417792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417792/commits/ac370e2cb75ad3a4ed8d112b631f3df6657915bb
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioq3-shareware/package.nix | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/io/ioq3-shareware/package.nix

diff --git a/pkgs/by-name/io/ioq3-shareware/package.nix b/pkgs/by-name/io/ioq3-shareware/package.nix
new file mode 100644
index 000000000000..88d82dbf340e
--- /dev/null
+++ b/pkgs/by-name/io/ioq3-shareware/package.nix
@@ -0,0 +1,39 @@
+{
+  ioquake3,
+  fetchurl,
+  runCommand,
+  lib,
+}:
+let
+  demo = fetchurl {
+    url = "https://ftp.gwdg.de/pub/misc/ftp.idsoftware.com/idstuff/quake3/linux/linuxq3ademo-1.11-6.x86.gz.sh";
+    hash = "sha256-ZN7j9ptueS0dpP4KyY/tx+seN+oQJ/tgmp+t0GFQpOw=";
+  };
+  apoint = fetchurl {
+    url = "https://ftp.gwdg.de/pub/misc/ftp.idsoftware.com/idstuff/quake3/linux/linuxq3apoint-1.32b-3.x86.run";
+    hash = "sha256-w2EyxVVrNeAZUPHpxkYjUDOlEw+HrXdrorx77PT08YY=";
+  };
+  assets = runCommand "ioq3-assets" { } ''
+    mkdir -p $out/share/ioquake3
+    tail +356 ${apoint} | tar -zx baseq3
+    tail +165 ${demo} | tar -zx -C baseq3 --strip-components=1 demoq3/pak0.pk3
+    mv baseq3 $out/share/ioquake3/baseq3
+  '';
+in
+ioquake3.overrideAttrs (old: {
+  pname = "ioq3-shareware";
+  postInstall =
+    old.postInstall
+    + ''
+      ln -s ${assets}/share/ioquake3/baseq3/* $out/share/ioquake3/baseq3/
+    '';
+  meta = {
+    license = {
+      fullName = "QUAKE III: ARENA Point Release EULA";
+      url = "https://lvlworld.com/text/txt/point-release-EULA/essential";
+      free = false;
+    };
+    description = "ioquake3 with shareware assets";
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+  };
+})
