From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kitty: move to by-name
Date: Sat, 08 Mar 2025 11:33:40 +0000
Message-ID: <388182.patch.71b99a1d1433@nixpkgs.nixlore.dev>
In-Reply-To: <388182@nixpkgs.nixlore.dev>
References: <388182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388182/commits/71b99a1d14330a4ca7808d977b43700583df0b21
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/kitty/default.nix      | 338 ------------------
 ...h_bootstrap_with_different_launchers.patch |  13 -
 .../kitty/fix-test_ssh_env_vars.patch         |  13 -
 .../terminal-emulators/kitty/fix_setup.patch  |  13 -
 .../terminal-emulators/kitty/themes.nix       |  41 ---
 .../kitty/zsh-compinit.patch                  |  13 -
 pkgs/by-name/ki/kitty-themes/package.nix      |  41 +++
 ...h_bootstrap_with_different_launchers.patch |  13 +
 .../ki/kitty/fix-test_ssh_env_vars.patch      |  13 +
 pkgs/by-name/ki/kitty/fix_setup.patch         |  13 +
 pkgs/by-name/ki/kitty/package.nix             | 338 ++++++++++++++++++
 pkgs/by-name/ki/kitty/zsh-compinit.patch      |  13 +
 pkgs/top-level/all-packages.nix               |   4 +-
 13 files changed, 432 insertions(+), 434 deletions(-)
 delete mode 100644 pkgs/applications/terminal-emulators/kitty/default.nix
 delete mode 100644 pkgs/applications/terminal-emulators/kitty/disable-test_ssh_bootstrap_with_different_launchers.patch
 delete mode 100644 pkgs/applications/terminal-emulators/kitty/fix-test_ssh_env_vars.patch
 delete mode 100644 pkgs/applications/terminal-emulators/kitty/fix_setup.patch
 delete mode 100644 pkgs/applications/terminal-emulators/kitty/themes.nix
 delete mode 100644 pkgs/applications/terminal-emulators/kitty/zsh-compinit.patch
 create mode 100644 pkgs/by-name/ki/kitty-themes/package.nix
 create mode 100644 pkgs/by-name/ki/kitty/disable-test_ssh_bootstrap_with_different_launchers.patch
 create mode 100644 pkgs/by-name/ki/kitty/fix-test_ssh_env_vars.patch
 create mode 100644 pkgs/by-name/ki/kitty/fix_setup.patch
 create mode 100644 pkgs/by-name/ki/kitty/package.nix
 create mode 100644 pkgs/by-name/ki/kitty/zsh-compinit.patch

diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
deleted file mode 100644
index a95a45affb55..000000000000
--- a/pkgs/applications/terminal-emulators/kitty/default.nix
+++ /dev/null
@@ -1,338 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3Packages,
-  libunistring,
-  harfbuzz,
-  fontconfig,
-  pkg-config,
-  ncurses,
-  imagemagick,
-  libstartup_notification,
-  libGL,
-  libX11,
-  libXrandr,
-  libXinerama,
-  libXcursor,
-  libxkbcommon,
-  libXi,
-  libXext,
-  wayland-protocols,
-  wayland,
-  xxHash,
-  nerd-fonts,
-  lcms2,
-  librsync,
-  openssl,
-  installShellFiles,
-  dbus,
-  sudo,
-  Libsystem,
-  Cocoa,
-  Kernel,
-  UniformTypeIdentifiers,
-  UserNotifications,
-  libcanberra,
-  libicns,
-  wayland-scanner,
-  libpng,
-  python3,
-  zlib,
-  simde,
-  bashInteractive,
-  zsh,
-  fish,
-  nixosTests,
-  go_1_23,
-  buildGo123Module,
-  nix-update-script,
-  makeBinaryWrapper,
-  autoSignDarwinBinariesHook,
-  cairo,
-}:
-
-with python3Packages;
-buildPythonApplication rec {
-  pname = "kitty";
-  version = "0.40.0";
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "kovidgoyal";
-    repo = "kitty";
-    tag = "v${version}";
-    hash = "sha256-c+u+lMuokDR8kWM0an3jFPC/qoK2RZTKqHZtfEnqtnM=";
-  };
-
-  goModules =
-    (buildGo123Module {
-      pname = "kitty-go-modules";
-      inherit src version;
-      vendorHash = "sha256-gBEzW2k1HDDmg1P1t6u90Lf1lLe1IKGpF2T9iCA31qs=";
-    }).goModules;
-
-  buildInputs =
-    [
-      harfbuzz
-      ncurses
-      simde
-      lcms2
-      librsync
-      matplotlib
-      openssl.dev
-      xxHash
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Cocoa
-      Kernel
-      UniformTypeIdentifiers
-      UserNotifications
-      libpng
-      python3
-      zlib
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-      Libsystem
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      fontconfig
-      libunistring
-      libcanberra
-      libX11
-      libXrandr
-      libXinerama
-      libXcursor
-      libxkbcommon
-      libXi
-      libXext
-      wayland-protocols
-      wayland
-      dbus
-      libGL
-      cairo
-    ];
-
-  nativeBuildInputs =
-    [
-      installShellFiles
-      ncurses
-      pkg-config
-      sphinx
-      furo
-      sphinx-copybutton
-      sphinxext-opengraph
-      sphinx-inline-tabs
-      go_1_23
-      fontconfig
-      makeBinaryWrapper
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      imagemagick
-      libicns # For the png2icns tool.
-      autoSignDarwinBinariesHook
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      wayland-scanner
-    ];
-
-  depsBuildBuild = [ pkg-config ];
-
-  outputs = [
-    "out"
-    "terminfo"
-    "shell_integration"
-    "kitten"
-  ];
-
-  patches = [
-    # Gets `test_ssh_env_vars` to pass when `bzip2` is in the output of `env`.
-    ./fix-test_ssh_env_vars.patch
-
-    # Needed on darwin
-
-    # Gets `test_ssh_shell_integration` to pass for `zsh` when `compinit` complains about
-    # permissions.
-    ./zsh-compinit.patch
-
-    # Skip `test_ssh_bootstrap_with_different_launchers` when launcher is `zsh` since it causes:
-    # OSError: master_fd is in error condition
-    ./disable-test_ssh_bootstrap_with_different_launchers.patch
-
-    # Temporary fix for setup.py until it's merged upstream
-    ./fix_setup.patch
-  ];
-
-  hardeningDisable = [
-    # causes redefinition of _FORTIFY_SOURCE
-    "fortify3"
-  ];
-
-  env.CGO_ENABLED = 0;
-  GOFLAGS = "-trimpath";
-
-  configurePhase = ''
-    export GOCACHE=$TMPDIR/go-cache
-    export GOPATH="$TMPDIR/go"
-    export GOPROXY=off
-    cp -r --reflink=auto $goModules vendor
-  '';
-
-  buildPhase =
-    let
-      commonOptions = ''
-        --update-check-interval=0 \
-        --shell-integration=enabled\ no-rc
-      '';
-      darwinOptions = ''
-        --disable-link-time-optimization \
-        ${commonOptions}
-      '';
-    in
-    ''
-      runHook preBuild
-
-      # Add the font by hand because fontconfig does not finds it in darwin
-      mkdir ./fonts/
-      cp "${nerd-fonts.symbols-only}/share/fonts/truetype/NerdFonts/Symbols/SymbolsNerdFontMono-Regular.ttf" ./fonts/
-
-      ${
-        if stdenv.hostPlatform.isDarwin then
-          ''
-            ${python.pythonOnBuildForHost.interpreter} setup.py build ${darwinOptions}
-            make docs
-            ${python.pythonOnBuildForHost.interpreter} setup.py kitty.app ${darwinOptions}
-          ''
-        else
-          ''
-            ${python.pythonOnBuildForHost.interpreter} setup.py linux-package \
-            --egl-library='${lib.getLib libGL}/lib/libEGL.so.1' \
-            --startup-notification-library='${libstartup_notification}/lib/libstartup-notification-1.so' \
-            --canberra-library='${libcanberra}/lib/libcanberra.so' \
-            --fontconfig-library='${fontconfig.lib}/lib/libfontconfig.so' \
-            ${commonOptions}
-            ${python.pythonOnBuildForHost.interpreter} setup.py build-launcher
-          ''
-      }
-      runHook postBuild
-    '';
-
-  nativeCheckInputs =
-    [
-      pillow
-
-      # Shells needed for shell integration tests
-      bashInteractive
-      zsh
-      fish
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      # integration tests need sudo
-      sudo
-    ];
-
-  # skip failing tests due to darwin sandbox
-  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # can be re-enabled with the next kitty release, see https://github.com/kovidgoyal/kitty/pull/7939
-    substituteInPlace kitty_tests/file_transmission.py \
-      --replace test_transfer_send dont_test_transfer_send
-    # theme collection test starts an http server
-    rm tools/themes/collection_test.go
-    # passwd_test tries to exec /usr/bin/dscl
-    rm tools/utils/passwd_test.go
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-
-    # Fontconfig error: Cannot load default config file: No such file: (null)
-    export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
-
-    # Required for `test_ssh_shell_integration` to pass.
-    export TERM=kitty
-
-    make test
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out"
-    mkdir -p "$kitten/bin"
-    ${
-      if stdenv.hostPlatform.isDarwin then
-        ''
-          mkdir "$out/bin"
-          ln -s ../Applications/kitty.app/Contents/MacOS/kitty "$out/bin/kitty"
-          ln -s ../Applications/kitty.app/Contents/MacOS/kitten "$out/bin/kitten"
-          cp ./kitty.app/Contents/MacOS/kitten "$kitten/bin/kitten"
-          mkdir "$out/Applications"
-          cp -r kitty.app "$out/Applications/kitty.app"
-
-          installManPage 'docs/_build/man/kitty.1'
-        ''
-      else
-        ''
-          cp -r linux-package/{bin,share,lib} "$out"
-          cp linux-package/bin/kitten "$kitten/bin/kitten"
-        ''
-    }
-
-    # dereference the `kitty` symlink to make sure the actual executable
-    # is wrapped on macOS as well (and not just the symlink)
-    wrapProgram $(realpath "$out/bin/kitty") --prefix PATH : "$out/bin:${
-      lib.makeBinPath [
-        imagemagick
-        ncurses.dev
-      ]
-    }"
-
-    installShellCompletion --cmd kitty \
-      --bash <("$out/bin/kitty" +complete setup bash) \
-      --fish <("$out/bin/kitty" +complete setup fish2) \
-      --zsh  <("$out/bin/kitty" +complete setup zsh)
-
-    terminfo_src=${
-      if stdenv.hostPlatform.isDarwin then
-        ''"$out/Applications/kitty.app/Contents/Resources/terminfo"''
-      else
-        "$out/share/terminfo"
-    }
-
-    mkdir -p $terminfo/share
-    mv "$terminfo_src" $terminfo/share/terminfo
-
-    mkdir -p "$out/nix-support"
-    echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
-
-    cp -r 'shell-integration' "$shell_integration"
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      default = nixosTests.terminal-emulators.kitty;
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/kovidgoyal/kitty";
-    description = "The fast, feature-rich, GPU based terminal emulator";
-    license = licenses.gpl3Only;
-    changelog = [
-      "https://sw.kovidgoyal.net/kitty/changelog/"
-      "https://github.com/kovidgoyal/kitty/blob/v${version}/docs/changelog.rst"
-    ];
-    platforms = platforms.darwin ++ platforms.linux;
-    mainProgram = "kitty";
-    maintainers = with maintainers; [
-      tex
-      rvolosatovs
-      Luflosi
-      kashw2
-      leiserfg
-    ];
-  };
-}
diff --git a/pkgs/applications/terminal-emulators/kitty/disable-test_ssh_bootstrap_with_different_launchers.patch b/pkgs/applications/terminal-emulators/kitty/disable-test_ssh_bootstrap_with_different_launchers.patch
deleted file mode 100644
index 584815b9e07a..000000000000
--- a/pkgs/applications/terminal-emulators/kitty/disable-test_ssh_bootstrap_with_different_launchers.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/kitty_tests/ssh.py b/kitty_tests/ssh.py
-index 1f424146..d3cc191b 100644
---- a/kitty_tests/ssh.py
-+++ b/kitty_tests/ssh.py
-@@ -166,7 +166,7 @@ def test_ssh_bootstrap_with_different_launchers(self):
-             for sh in self.all_possible_sh:
-                 if sh == 'sh' or 'python' in sh:
-                     q = shutil.which(launcher)
--                    if q:
-+                    if q and not 'zsh' in q:
-                         with self.subTest(sh=sh, launcher=q), tempfile.TemporaryDirectory() as tdir:
-                             self.check_bootstrap(sh, tdir, test_script='env; exit 0', SHELL_INTEGRATION_VALUE='', launcher=q)
- 
diff --git a/pkgs/applications/terminal-emulators/kitty/fix-test_ssh_env_vars.patch b/pkgs/applications/terminal-emulators/kitty/fix-test_ssh_env_vars.patch
deleted file mode 100644
index 719b38b48159..000000000000
--- a/pkgs/applications/terminal-emulators/kitty/fix-test_ssh_env_vars.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/kitty_tests/ssh.py b/kitty_tests/ssh.py
-index 7b3bdbeb..710aeceb 100644
---- a/kitty_tests/ssh.py
-+++ b/kitty_tests/ssh.py
-@@ -272,8 +272,6 @@ def check_bootstrap(self, sh, home_dir, login_shell='', SHELL_INTEGRATION_VALUE=
- 
-             def check_untar_or_fail():
-                 q = pty.screen_contents()
--                if 'bzip2' in q:
--                    raise ValueError('Untarring failed with screen contents:\n' + q)
-                 return 'UNTAR_DONE' in q
-             pty.wait_till(check_untar_or_fail)
-             self.assertTrue(os.path.exists(os.path.join(home_dir, '.terminfo/kitty.terminfo')))
diff --git a/pkgs/applications/terminal-emulators/kitty/fix_setup.patch b/pkgs/applications/terminal-emulators/kitty/fix_setup.patch
deleted file mode 100644
index 7197f3ddc653..000000000000
--- a/pkgs/applications/terminal-emulators/kitty/fix_setup.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 9e9c3f177..8183a3b69 100755
---- a/setup.py
-+++ b/setup.py
-@@ -1778,7 +1778,7 @@ def repl(name: str, raw: str, defval: Union[str, float, FrozenSet[str]], val: Un
-             return raw
-         tname = type(defval).__name__
-         if tname == 'frozenset':
--            tname = 'typing.FrozenSet[str]'
-+            tname = 'frozenset[str]'
-         prefix = f'{name}: {tname} ='
-         nraw = raw.replace(f'{prefix} {defval!r}', f'{prefix} {val!r}', 1)
-         if nraw == raw:
diff --git a/pkgs/applications/terminal-emulators/kitty/themes.nix b/pkgs/applications/terminal-emulators/kitty/themes.nix
deleted file mode 100644
index c51e908aad84..000000000000
--- a/pkgs/applications/terminal-emulators/kitty/themes.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, unstableGitUpdater
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "kitty-themes";
-  version = "0-unstable-2024-08-14";
-
-  src = fetchFromGitHub {
-    owner = "kovidgoyal";
-    repo = "kitty-themes";
-    rev = "cdf1ed4134815f58727f8070f997552f86b58892";
-    hash = "sha256-vt5y3Ai1KMgRhFrkfhA8G9Ve6BEFrgkCF3ssGlOdekw=";
-  };
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 -t $out/share/kitty-themes/ themes.json
-    mv themes $out/share/kitty-themes
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    homepage = "https://github.com/kovidgoyal/kitty-themes";
-    description = "Themes for the kitty terminal emulator";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/terminal-emulators/kitty/zsh-compinit.patch b/pkgs/applications/terminal-emulators/kitty/zsh-compinit.patch
deleted file mode 100644
index 168f80cb6733..000000000000
--- a/pkgs/applications/terminal-emulators/kitty/zsh-compinit.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/kitty_tests/ssh.py b/kitty_tests/ssh.py
-index 1f424146..d9a65d25 100644
---- a/kitty_tests/ssh.py
-+++ b/kitty_tests/ssh.py
-@@ -268,6 +268,8 @@ def check_untar_or_fail():
-                 return 'UNTAR_DONE' in q
-             pty.wait_till(check_untar_or_fail)
-             self.assertTrue(os.path.exists(os.path.join(home_dir, '.terminfo/kitty.terminfo')))
-+            if login_shell == 'zsh':
-+                pty.send_cmd_to_child('y')
-             if SHELL_INTEGRATION_VALUE != 'enabled':
-                 pty.wait_till(lambda: len(pty.screen_contents().splitlines()) > 1)
-                 self.assertEqual(pty.screen.cursor.shape, 0)
diff --git a/pkgs/by-name/ki/kitty-themes/package.nix b/pkgs/by-name/ki/kitty-themes/package.nix
new file mode 100644
index 000000000000..c51e908aad84
--- /dev/null
+++ b/pkgs/by-name/ki/kitty-themes/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, unstableGitUpdater
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "kitty-themes";
+  version = "0-unstable-2024-08-14";
+
+  src = fetchFromGitHub {
+    owner = "kovidgoyal";
+    repo = "kitty-themes";
+    rev = "cdf1ed4134815f58727f8070f997552f86b58892";
+    hash = "sha256-vt5y3Ai1KMgRhFrkfhA8G9Ve6BEFrgkCF3ssGlOdekw=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share/kitty-themes/ themes.json
+    mv themes $out/share/kitty-themes
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    homepage = "https://github.com/kovidgoyal/kitty-themes";
+    description = "Themes for the kitty terminal emulator";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ki/kitty/disable-test_ssh_bootstrap_with_different_launchers.patch b/pkgs/by-name/ki/kitty/disable-test_ssh_bootstrap_with_different_launchers.patch
new file mode 100644
index 000000000000..584815b9e07a
--- /dev/null
+++ b/pkgs/by-name/ki/kitty/disable-test_ssh_bootstrap_with_different_launchers.patch
@@ -0,0 +1,13 @@
+diff --git a/kitty_tests/ssh.py b/kitty_tests/ssh.py
+index 1f424146..d3cc191b 100644
+--- a/kitty_tests/ssh.py
++++ b/kitty_tests/ssh.py
+@@ -166,7 +166,7 @@ def test_ssh_bootstrap_with_different_launchers(self):
+             for sh in self.all_possible_sh:
+                 if sh == 'sh' or 'python' in sh:
+                     q = shutil.which(launcher)
+-                    if q:
++                    if q and not 'zsh' in q:
+                         with self.subTest(sh=sh, launcher=q), tempfile.TemporaryDirectory() as tdir:
+                             self.check_bootstrap(sh, tdir, test_script='env; exit 0', SHELL_INTEGRATION_VALUE='', launcher=q)
+ 
diff --git a/pkgs/by-name/ki/kitty/fix-test_ssh_env_vars.patch b/pkgs/by-name/ki/kitty/fix-test_ssh_env_vars.patch
new file mode 100644
index 000000000000..719b38b48159
--- /dev/null
+++ b/pkgs/by-name/ki/kitty/fix-test_ssh_env_vars.patch
@@ -0,0 +1,13 @@
+diff --git a/kitty_tests/ssh.py b/kitty_tests/ssh.py
+index 7b3bdbeb..710aeceb 100644
+--- a/kitty_tests/ssh.py
++++ b/kitty_tests/ssh.py
+@@ -272,8 +272,6 @@ def check_bootstrap(self, sh, home_dir, login_shell='', SHELL_INTEGRATION_VALUE=
+ 
+             def check_untar_or_fail():
+                 q = pty.screen_contents()
+-                if 'bzip2' in q:
+-                    raise ValueError('Untarring failed with screen contents:\n' + q)
+                 return 'UNTAR_DONE' in q
+             pty.wait_till(check_untar_or_fail)
+             self.assertTrue(os.path.exists(os.path.join(home_dir, '.terminfo/kitty.terminfo')))
diff --git a/pkgs/by-name/ki/kitty/fix_setup.patch b/pkgs/by-name/ki/kitty/fix_setup.patch
new file mode 100644
index 000000000000..7197f3ddc653
--- /dev/null
+++ b/pkgs/by-name/ki/kitty/fix_setup.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 9e9c3f177..8183a3b69 100755
+--- a/setup.py
++++ b/setup.py
+@@ -1778,7 +1778,7 @@ def repl(name: str, raw: str, defval: Union[str, float, FrozenSet[str]], val: Un
+             return raw
+         tname = type(defval).__name__
+         if tname == 'frozenset':
+-            tname = 'typing.FrozenSet[str]'
++            tname = 'frozenset[str]'
+         prefix = f'{name}: {tname} ='
+         nraw = raw.replace(f'{prefix} {defval!r}', f'{prefix} {val!r}', 1)
+         if nraw == raw:
diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
new file mode 100644
index 000000000000..a95a45affb55
--- /dev/null
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -0,0 +1,338 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  libunistring,
+  harfbuzz,
+  fontconfig,
+  pkg-config,
+  ncurses,
+  imagemagick,
+  libstartup_notification,
+  libGL,
+  libX11,
+  libXrandr,
+  libXinerama,
+  libXcursor,
+  libxkbcommon,
+  libXi,
+  libXext,
+  wayland-protocols,
+  wayland,
+  xxHash,
+  nerd-fonts,
+  lcms2,
+  librsync,
+  openssl,
+  installShellFiles,
+  dbus,
+  sudo,
+  Libsystem,
+  Cocoa,
+  Kernel,
+  UniformTypeIdentifiers,
+  UserNotifications,
+  libcanberra,
+  libicns,
+  wayland-scanner,
+  libpng,
+  python3,
+  zlib,
+  simde,
+  bashInteractive,
+  zsh,
+  fish,
+  nixosTests,
+  go_1_23,
+  buildGo123Module,
+  nix-update-script,
+  makeBinaryWrapper,
+  autoSignDarwinBinariesHook,
+  cairo,
+}:
+
+with python3Packages;
+buildPythonApplication rec {
+  pname = "kitty";
+  version = "0.40.0";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "kovidgoyal";
+    repo = "kitty";
+    tag = "v${version}";
+    hash = "sha256-c+u+lMuokDR8kWM0an3jFPC/qoK2RZTKqHZtfEnqtnM=";
+  };
+
+  goModules =
+    (buildGo123Module {
+      pname = "kitty-go-modules";
+      inherit src version;
+      vendorHash = "sha256-gBEzW2k1HDDmg1P1t6u90Lf1lLe1IKGpF2T9iCA31qs=";
+    }).goModules;
+
+  buildInputs =
+    [
+      harfbuzz
+      ncurses
+      simde
+      lcms2
+      librsync
+      matplotlib
+      openssl.dev
+      xxHash
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Cocoa
+      Kernel
+      UniformTypeIdentifiers
+      UserNotifications
+      libpng
+      python3
+      zlib
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+      Libsystem
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      fontconfig
+      libunistring
+      libcanberra
+      libX11
+      libXrandr
+      libXinerama
+      libXcursor
+      libxkbcommon
+      libXi
+      libXext
+      wayland-protocols
+      wayland
+      dbus
+      libGL
+      cairo
+    ];
+
+  nativeBuildInputs =
+    [
+      installShellFiles
+      ncurses
+      pkg-config
+      sphinx
+      furo
+      sphinx-copybutton
+      sphinxext-opengraph
+      sphinx-inline-tabs
+      go_1_23
+      fontconfig
+      makeBinaryWrapper
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      imagemagick
+      libicns # For the png2icns tool.
+      autoSignDarwinBinariesHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      wayland-scanner
+    ];
+
+  depsBuildBuild = [ pkg-config ];
+
+  outputs = [
+    "out"
+    "terminfo"
+    "shell_integration"
+    "kitten"
+  ];
+
+  patches = [
+    # Gets `test_ssh_env_vars` to pass when `bzip2` is in the output of `env`.
+    ./fix-test_ssh_env_vars.patch
+
+    # Needed on darwin
+
+    # Gets `test_ssh_shell_integration` to pass for `zsh` when `compinit` complains about
+    # permissions.
+    ./zsh-compinit.patch
+
+    # Skip `test_ssh_bootstrap_with_different_launchers` when launcher is `zsh` since it causes:
+    # OSError: master_fd is in error condition
+    ./disable-test_ssh_bootstrap_with_different_launchers.patch
+
+    # Temporary fix for setup.py until it's merged upstream
+    ./fix_setup.patch
+  ];
+
+  hardeningDisable = [
+    # causes redefinition of _FORTIFY_SOURCE
+    "fortify3"
+  ];
+
+  env.CGO_ENABLED = 0;
+  GOFLAGS = "-trimpath";
+
+  configurePhase = ''
+    export GOCACHE=$TMPDIR/go-cache
+    export GOPATH="$TMPDIR/go"
+    export GOPROXY=off
+    cp -r --reflink=auto $goModules vendor
+  '';
+
+  buildPhase =
+    let
+      commonOptions = ''
+        --update-check-interval=0 \
+        --shell-integration=enabled\ no-rc
+      '';
+      darwinOptions = ''
+        --disable-link-time-optimization \
+        ${commonOptions}
+      '';
+    in
+    ''
+      runHook preBuild
+
+      # Add the font by hand because fontconfig does not finds it in darwin
+      mkdir ./fonts/
+      cp "${nerd-fonts.symbols-only}/share/fonts/truetype/NerdFonts/Symbols/SymbolsNerdFontMono-Regular.ttf" ./fonts/
+
+      ${
+        if stdenv.hostPlatform.isDarwin then
+          ''
+            ${python.pythonOnBuildForHost.interpreter} setup.py build ${darwinOptions}
+            make docs
+            ${python.pythonOnBuildForHost.interpreter} setup.py kitty.app ${darwinOptions}
+          ''
+        else
+          ''
+            ${python.pythonOnBuildForHost.interpreter} setup.py linux-package \
+            --egl-library='${lib.getLib libGL}/lib/libEGL.so.1' \
+            --startup-notification-library='${libstartup_notification}/lib/libstartup-notification-1.so' \
+            --canberra-library='${libcanberra}/lib/libcanberra.so' \
+            --fontconfig-library='${fontconfig.lib}/lib/libfontconfig.so' \
+            ${commonOptions}
+            ${python.pythonOnBuildForHost.interpreter} setup.py build-launcher
+          ''
+      }
+      runHook postBuild
+    '';
+
+  nativeCheckInputs =
+    [
+      pillow
+
+      # Shells needed for shell integration tests
+      bashInteractive
+      zsh
+      fish
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      # integration tests need sudo
+      sudo
+    ];
+
+  # skip failing tests due to darwin sandbox
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # can be re-enabled with the next kitty release, see https://github.com/kovidgoyal/kitty/pull/7939
+    substituteInPlace kitty_tests/file_transmission.py \
+      --replace test_transfer_send dont_test_transfer_send
+    # theme collection test starts an http server
+    rm tools/themes/collection_test.go
+    # passwd_test tries to exec /usr/bin/dscl
+    rm tools/utils/passwd_test.go
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    # Fontconfig error: Cannot load default config file: No such file: (null)
+    export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
+
+    # Required for `test_ssh_shell_integration` to pass.
+    export TERM=kitty
+
+    make test
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    mkdir -p "$kitten/bin"
+    ${
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          mkdir "$out/bin"
+          ln -s ../Applications/kitty.app/Contents/MacOS/kitty "$out/bin/kitty"
+          ln -s ../Applications/kitty.app/Contents/MacOS/kitten "$out/bin/kitten"
+          cp ./kitty.app/Contents/MacOS/kitten "$kitten/bin/kitten"
+          mkdir "$out/Applications"
+          cp -r kitty.app "$out/Applications/kitty.app"
+
+          installManPage 'docs/_build/man/kitty.1'
+        ''
+      else
+        ''
+          cp -r linux-package/{bin,share,lib} "$out"
+          cp linux-package/bin/kitten "$kitten/bin/kitten"
+        ''
+    }
+
+    # dereference the `kitty` symlink to make sure the actual executable
+    # is wrapped on macOS as well (and not just the symlink)
+    wrapProgram $(realpath "$out/bin/kitty") --prefix PATH : "$out/bin:${
+      lib.makeBinPath [
+        imagemagick
+        ncurses.dev
+      ]
+    }"
+
+    installShellCompletion --cmd kitty \
+      --bash <("$out/bin/kitty" +complete setup bash) \
+      --fish <("$out/bin/kitty" +complete setup fish2) \
+      --zsh  <("$out/bin/kitty" +complete setup zsh)
+
+    terminfo_src=${
+      if stdenv.hostPlatform.isDarwin then
+        ''"$out/Applications/kitty.app/Contents/Resources/terminfo"''
+      else
+        "$out/share/terminfo"
+    }
+
+    mkdir -p $terminfo/share
+    mv "$terminfo_src" $terminfo/share/terminfo
+
+    mkdir -p "$out/nix-support"
+    echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
+
+    cp -r 'shell-integration' "$shell_integration"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      default = nixosTests.terminal-emulators.kitty;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/kovidgoyal/kitty";
+    description = "The fast, feature-rich, GPU based terminal emulator";
+    license = licenses.gpl3Only;
+    changelog = [
+      "https://sw.kovidgoyal.net/kitty/changelog/"
+      "https://github.com/kovidgoyal/kitty/blob/v${version}/docs/changelog.rst"
+    ];
+    platforms = platforms.darwin ++ platforms.linux;
+    mainProgram = "kitty";
+    maintainers = with maintainers; [
+      tex
+      rvolosatovs
+      Luflosi
+      kashw2
+      leiserfg
+    ];
+  };
+}
diff --git a/pkgs/by-name/ki/kitty/zsh-compinit.patch b/pkgs/by-name/ki/kitty/zsh-compinit.patch
new file mode 100644
index 000000000000..168f80cb6733
--- /dev/null
+++ b/pkgs/by-name/ki/kitty/zsh-compinit.patch
@@ -0,0 +1,13 @@
+diff --git a/kitty_tests/ssh.py b/kitty_tests/ssh.py
+index 1f424146..d9a65d25 100644
+--- a/kitty_tests/ssh.py
++++ b/kitty_tests/ssh.py
+@@ -268,6 +268,8 @@ def check_untar_or_fail():
+                 return 'UNTAR_DONE' in q
+             pty.wait_till(check_untar_or_fail)
+             self.assertTrue(os.path.exists(os.path.join(home_dir, '.terminfo/kitty.terminfo')))
++            if login_shell == 'zsh':
++                pty.send_cmd_to_child('y')
+             if SHELL_INTEGRATION_VALUE != 'enabled':
+                 pty.wait_till(lambda: len(pty.screen_contents().splitlines()) > 1)
+                 self.assertEqual(pty.screen.cursor.shape, 0)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8588c147b936..75fbcd25b499 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1516,7 +1516,7 @@ with pkgs;
 
   cool-retro-term = libsForQt5.callPackage ../applications/terminal-emulators/cool-retro-term { };
 
-  kitty = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/kitty {
+  kitty = darwin.apple_sdk_11_0.callPackage ../by-name/ki/kitty/package.nix {
     harfbuzz = harfbuzz.override { withCoreText = stdenv.hostPlatform.isDarwin; };
     inherit (darwin) autoSignDarwinBinariesHook;
     inherit (darwin.apple_sdk_11_0) Libsystem;
@@ -1528,8 +1528,6 @@ with pkgs;
     ;
   };
 
-  kitty-themes  = callPackage ../applications/terminal-emulators/kitty/themes.nix { };
-
   mlterm = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/mlterm { };
   mlterm-wayland = mlterm.override {
     enableX11 = false;
