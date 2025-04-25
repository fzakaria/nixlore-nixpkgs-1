From: =?utf-8?q?Dennis_Vestergaard_V=C3=A6rum?= <github@varum.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenmap: init at 7.95
Date: Fri, 25 Apr 2025 15:23:25 +0000
Message-ID: <401785.patch.391e077808a7@nixpkgs.nixlore.dev>
In-Reply-To: <401785@nixpkgs.nixlore.dev>
References: <401785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401785/commits/391e077808a7253a7442f4d7b8de29c4d3ede073
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenmap/package.nix | 80 ++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ze/zenmap/package.nix

diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
new file mode 100644
index 000000000000..891c46982585
--- /dev/null
+++ b/pkgs/by-name/ze/zenmap/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  python3Packages,
+  nmap,
+  xterm,
+  gtk3,
+  wrapGAppsHook3,
+  gobject-introspection,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "zenmap";
+  version = nmap.version;
+  src = nmap.src;
+  sourceRoot = "${nmap.name}/zenmap";
+
+  format = "pyproject";
+
+  buildInputs = [
+    nmap
+    xterm
+    gtk3
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    setuptools
+    pygobject3
+  ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/zenmap" \
+      --prefix PATH : ${lib.makeBinPath [ nmap ]}
+
+    # Icons
+    install -Dm 644 "zenmapCore/data/pixmaps/zenmap.png" -t "$out/share/pixmaps/"
+
+    # Desktop-files for application
+    install -Dm 644 "install_scripts/unix/zenmap.desktop" -t "$out/share/applications/"
+    substituteInPlace "$out/share/applications/zenmap.desktop" \
+        --replace-fail "Exec=zenmap %F" \
+                      "Exec=$out/bin/zenmap %F"
+
+    install -Dm 644 "install_scripts/unix/zenmap-root.desktop" -t "$out/share/applications/"
+    substituteInPlace "$out/share/applications/zenmap-root.desktop" \
+        --replace-fail "TryExec=su-to-zenmap.sh" \
+                      "TryExec=$out/bin/su-to-zenmap.sh" \
+        --replace-fail "Exec=su-to-zenmap.sh %F" \
+                      "Exec=$out/bin/su-to-zenmap.sh %F"
+
+    install -Dm 755 "install_scripts/unix/su-to-zenmap.sh" -t "$out/bin/"
+    substituteInPlace "$out/bin/su-to-zenmap.sh" \
+        --replace-fail 'COMMAND="zenmap"' \
+                      'COMMAND="'"$out/bin/zenmap"'"' \
+        --replace-fail 'xterm' \
+                      '"${xterm}/bin/xterm"'
+  '';
+
+  checkPhase = ''
+    cd test
+    ${python3Packages.python.interpreter} run_tests.py
+  '';
+
+  meta = nmap.meta // {
+    description = "GUI for nmap, a free and open source utility for network discovery and security auditing";
+
+    homepage = "https://nmap.org/zenmap/";
+
+    # I believe that will work on all platforms,
+    # but I have only able to tested it on Linux (x86_64 & aarch64)
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      dvaerum
+    ];
+  };
+}
