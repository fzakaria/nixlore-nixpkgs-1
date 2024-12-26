From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] highscore: init
Date: Thu, 26 Dec 2024 23:07:38 +0000
Message-ID: <368431.patch.2e3012d86710@nixpkgs.nixlore.dev>
In-Reply-To: <368431@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431/commits/2e3012d8671036736eb667668971921bf940982d
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore/package.nix | 73 +++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore/package.nix

diff --git a/pkgs/by-name/hi/highscore/package.nix b/pkgs/by-name/hi/highscore/package.nix
new file mode 100644
index 000000000000..9ca252e1ff23
--- /dev/null
+++ b/pkgs/by-name/hi/highscore/package.nix
@@ -0,0 +1,73 @@
+{
+  symlinkJoin,
+  wrapGAppsHook4,
+  gtk4,
+  feedbackd,
+  librsvg,
+  glycin-loaders,
+  highscore-unwrapped,
+  highscore-blastem,
+  highscore-bsnes,
+  highscore-desmume,
+  highscore-gearsystem,
+  highscore-mednafen,
+  highscore-mgba,
+  highscore-mupen64plus,
+  highscore-nestopia,
+  highscore-prosystem,
+  highscore-sameboy,
+  highscore-stella,
+
+  # Allow users to override
+  cores ? builtins.filter (p: p.meta.available) [
+    highscore-blastem
+    highscore-bsnes
+    highscore-desmume
+    highscore-gearsystem
+    highscore-mednafen
+    highscore-mgba
+    highscore-mupen64plus
+    highscore-nestopia
+    highscore-prosystem
+    highscore-sameboy
+    highscore-stella
+  ],
+}:
+
+symlinkJoin {
+  pname = "highscore";
+  inherit (highscore-unwrapped) version meta;
+
+  paths = [ highscore-unwrapped ] ++ cores;
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    # For gsettings-schemas
+    highscore-unwrapped
+    gtk4
+    feedbackd
+    # For GDK_PIXBUF_MODULE_FILE
+    librsvg
+  ];
+
+  dontWrapGApps = true;
+
+  # symlinkJoin doesn't run other build phases
+  postBuild = ''
+    rm $out/share/dbus-1/services/app.drey.Highscore{,.SearchProvider}.service
+    cp {${highscore-unwrapped},$out}/share/dbus-1/services/app.drey.Highscore.service
+    cp {${highscore-unwrapped},$out}/share/dbus-1/services/app.drey.Highscore.SearchProvider.service
+    substituteInPlace $out/share/dbus-1/services/app.drey.Highscore{,.SearchProvider}.service \
+      --replace-fail "${highscore-unwrapped}" "$out"
+
+    gappsWrapperArgsHook
+
+    makeWrapper ${highscore-unwrapped}/bin/highscore $out/bin/highscore \
+      "''${gappsWrapperArgs[@]}" \
+      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share" \
+      --set HIGHSCORE_CORES_DIR $out/lib/highscore/cores
+  '';
+}
