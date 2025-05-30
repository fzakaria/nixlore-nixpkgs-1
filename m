From: "powwu" <hazy@vivaldi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archlinux-logout: init at 24.04-01
Date: Fri, 30 May 2025 22:17:13 +0000
Message-ID: <412499.patch.9b426db3a6fc@nixpkgs.nixlore.dev>
In-Reply-To: <412499@nixpkgs.nixlore.dev>
References: <412499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412499/commits/9b426db3a6fcb31b3719dffcf9a09cfe37cd921e
X-GitHub-Login: powwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/ar/archlinux-logout/package.nix | 86 ++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/ar/archlinux-logout/package.nix

diff --git a/pkgs/by-name/ar/archlinux-logout/package.nix b/pkgs/by-name/ar/archlinux-logout/package.nix
new file mode 100644
index 000000000000..f7647dee822e
--- /dev/null
+++ b/pkgs/by-name/ar/archlinux-logout/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  betterlockscreen,
+  gobject-introspection,
+  libwnck,
+  bash,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "archlinux-logout";
+  version = "24.04-01";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "arcolinux";
+    repo = "archlinux-logout";
+    tag = version;
+    hash = "sha256-zSsZsI6mPK7zzfHi00jahO4sAZ4bO2z13DjIom0ouQA=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    bash
+    libwnck
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    distro
+    psutil
+    pycairo
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 usr/bin/archlinux-logout $out/bin/archlinux-logout
+    install -Dm755 usr/bin/archlinux-betterlockscreen $out/bin/archlinux-betterlockscreen
+    cp -r usr/share $out/share
+    chmod +x  $out/share/archlinux-betterlockscreen/archlinux-betterlockscreen.py
+    chmod +x  $out/share/archlinux-logout/archlinux-logout.py
+    sed -i '1i #!/usr/bin/env python3' $out/share/archlinux-logout/archlinux-logout.py
+    install -Dm644 etc/archlinux-logout.conf $out/etc/archlinux-logout.conf
+    substituteInPlace $out/bin/archlinux-betterlockscreen \
+      --replace-fail "python3 /usr/share/archlinux-betterlockscreen/archlinux-betterlockscreen.py" '${placeholder "out"}/share/archlinux-betterlockscreen/archlinux-betterlockscreen.py $@'
+    substituteInPlace $out/bin/archlinux-logout \
+      --replace-fail "python3 /usr/share/archlinux-logout/archlinux-logout.py" '${placeholder "out"}/share/archlinux-logout/archlinux-logout.py $@' \
+      --replace-fail " sh" " bash"
+    substituteInPlace $out/share/applications/archlinux-betterlockscreen.desktop \
+      --replace-fail "/usr/bin/" ""
+    substituteInPlace $out/share/archlinux-logout/Functions.py \
+      --replace-fail "parents[3]" "parents[2]" \
+      --replace-fail '"/usr/bin/betterlockscreen"' "True"
+    patchShebangs $out/bin
+
+    runHook postInstall
+  '';
+
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+    "--prefix PATH : ${lib.makeBinPath [ betterlockscreen ]}"
+  ];
+
+  postFixup = ''
+    wrapPythonProgramsIn $out/share/archlinux-logout "$out $pythonPath"
+    wrapPythonProgramsIn $out/share/archlinux-betterlockscreen "$out $pythonPath"
+  '';
+
+  meta = {
+    description = "Widget displaying a transparent window allowing quick access to various power features";
+    homepage = "https://github.com/arcolinux/archlinux-logout";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "archlinux-logout";
+    maintainers = with lib.maintainers; [ powwu ];
+  };
+}
