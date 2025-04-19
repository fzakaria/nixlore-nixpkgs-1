From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] RelaGit: init at 0.16.11
Date: Sat, 19 Apr 2025 12:30:56 +0000
Message-ID: <400061.patch.b90dc7f635ea@nixpkgs.nixlore.dev>
In-Reply-To: <400061@nixpkgs.nixlore.dev>
References: <400061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400061/commits/b90dc7f635ea17deede65e870cde163ec0adfade
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/relagit/package.nix | 172 ++++++++++++++++++++++++++++
 1 file changed, 172 insertions(+)
 create mode 100644 pkgs/by-name/re/relagit/package.nix

diff --git a/pkgs/by-name/re/relagit/package.nix b/pkgs/by-name/re/relagit/package.nix
new file mode 100644
index 000000000000..c9ec2bf6bda0
--- /dev/null
+++ b/pkgs/by-name/re/relagit/package.nix
@@ -0,0 +1,172 @@
+{
+  copyDesktopItems,
+  darwin,
+  electron,
+  fetchFromGitHub,
+  git,
+  imagemagick,
+  lib,
+  makeDesktopItem,
+  makeWrapper,
+  nix-update-script,
+  nodejs,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
+  python3,
+  stdenv,
+}:
+
+let
+  targetSpecificBuildArgs =
+    {
+      "aarch64-darwin" = "--mac --arm64";
+      "x86_64-darwin" = "--mac --x64";
+      "x86_64-linux" = "--linux --x64";
+    }
+    ."${stdenv.hostPlatform.system}"
+      or (throw "relagit: arch ${stdenv.hostPlatform.system} not supported");
+
+  runtimePath = lib.makeBinPath [ git ];
+in
+
+stdenv.mkDerivation (finalAttrs: rec {
+  pname = "relagit";
+  version = "0.16.11";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "relagit";
+    repo = "relagit";
+    tag = "v${version}";
+    hash = "sha256-sNbhRLFgoTZogzTgfFANBNKzannHBwlFWdi08xCac4I=";
+    leaveDotGit = true;
+    postFetch = ''
+      git -C $out rev-parse HEAD > $out/COMMIT
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    git
+    nodejs
+    pnpmConfigHook
+    pnpm
+    python3
+    makeWrapper
+    imagemagick
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    copyDesktopItems
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 3;
+    hash = "sha256-dtFQp5EFe3gQ7sUk8a6sXWYf3uTDz19GsIVLmTeyZNU=";
+  };
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = true;
+  };
+
+  preBuild = ''
+    substituteInPlace ./electron.vite.config.ts \
+        --replace-fail \
+            "'git rev-parse HEAD'" \
+            "'cat COMMIT'"
+
+    substituteInPlace ./builder.cjs \
+        --replace-fail \
+            "codesign --force --deep -s - ./out/mac-arm64/RelaGit.app" \
+            ":" \
+        --replace-fail \
+            "codesign --force --deep -s - ./out/mac/RelaGit.app" \
+            ":"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # electronDist needs to be modifiable on Darwin
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    pnpm --offline electron-vite build
+    pnpm --offline electron-builder \
+      --dir \
+      ${targetSpecificBuildArgs} \
+      --config builder.cjs \
+      -c.electronDist=electron-dist \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    ${
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          mkdir -p $out/Applications
+          cp -r out/mac*/RelaGit.app $out/Applications
+          wrapProgram $out/Applications/RelaGit.app/Contents/MacOS/RelaGit \
+              --prefix PATH : ${runtimePath}
+        ''
+      else
+        ''
+          mkdir -p $out/share/relagit
+          cp -r out/linux-unpacked/{locales,resources{,.pak}} $out/share/relagit
+
+          mkdir -p $out/share/icons/hicolor/256x256/apps
+          magick convert build/icon.png -resize 256x256 $out/share/icons/hicolor/256x256/apps/relagit.png
+
+          makeWrapper ${lib.getExe electron} $out/bin/relagit \
+              --chdir $out/share/relagit/resources \
+              --add-flags $out/share/relagit/resources/app \
+              --set ELECTRON_FORCE_IS_PACKAGED 1 \
+              --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+              --prefix PATH : ${runtimePath} \
+              --inherit-argv0
+        ''
+    }
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "relagit";
+      exec = "relagit";
+      icon = "relagit";
+      desktopName = "RelaGit";
+      comment = meta.description;
+      categories = [
+        "Development"
+        "RevisionControl"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Elegant solution to graphical version control";
+    homepage = "https://rela.dev/";
+    changelog = "https://github.com/relagit/relagit/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ mschuwalow ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+  };
+})
