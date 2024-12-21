From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] fish: use finalAttrs.finalPackage
Date: Sat, 21 Dec 2024 22:39:04 +0000
Message-ID: <367229.patch.98ca712b8aca@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229/commits/98ca712b8aca3d7673bf18b0e5b643f8ae80a1ec
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 526 +++++++++++++++----------------
 1 file changed, 262 insertions(+), 264 deletions(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 894c1745046e..0ae9963d571a 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -148,284 +148,282 @@ let
       test $fenv_status -eq 0
     end # fenv
   '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fish";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "fish-shell";
+    repo = "fish-shell";
+    tag = finalAttrs.version;
+    hash = "sha256-BLbL5Tj3FQQCOeX5TWXMaxCpvdzZtKe5dDQi66uU/BM=";
+  };
+
+  env = {
+    FISH_BUILD_VERSION = finalAttrs.version;
+    # Skip tests that are known to be flaky in CI
+    CI = 1;
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-j1HCj1iZ5ZV8nfMmJq5ggPD4s+5V8IretDdoz+G3wWU=";
+  };
+
+  patches = [
+    # This test fails if the nix sandbox gets created on a filesystem that's
+    # mounted with the nosuid option.
+    ./disable_suid_test.patch
+
+    # We don’t want to run `/usr/libexec/path_helper` on nix-darwin,
+    # as it pulls in paths not tracked in the system configuration
+    # and messes up the order of `$PATH`. Upstream are unfortunately
+    # unwilling to accept a change for this and have recommended that
+    # it should be a distro‐specific patch instead.
+    #
+    # See:
+    #
+    # * <https://github.com/LnL7/nix-darwin/issues/122>
+    # * <https://github.com/fish-shell/fish-shell/issues/7142>
+    ./nix-darwin-path.patch
+  ];
+
+  # Fix FHS paths in tests
+  postPatch =
+    ''
+      substituteInPlace src/builtins/tests/test_tests.rs \
+        --replace-fail '"/bin/ls"' '"${lib.getExe' coreutils "ls"}"'
+
+      substituteInPlace src/tests/highlight.rs \
+        --replace-fail '"/bin/echo"' '"${lib.getExe' coreutils "echo"}"' \
+        --replace-fail '"/bin/c"' '"${lib.getExe' coreutils "c"}"' \
+        --replace-fail '"/bin/ca"' '"${lib.getExe' coreutils "ca"}"' \
+        --replace-fail '/usr' '/'
+
+      substituteInPlace tests/checks/cd.fish \
+        --replace-fail '/bin/pwd' '${lib.getExe' coreutils "pwd"}'
+
+      substituteInPlace tests/checks/redirect.fish \
+        --replace-fail '/bin/echo' '${lib.getExe' coreutils "echo"}'
+
+      substituteInPlace tests/checks/vars_as_commands.fish \
+        --replace-fail '/usr/bin' '${coreutils}/bin'
+
+      substituteInPlace tests/checks/jobs.fish \
+        --replace-fail 'ps -o' '${lib.getExe' procps "ps"} -o' \
+        --replace-fail '/bin/echo' '${lib.getExe' coreutils "echo"}'
+
+      substituteInPlace tests/checks/job-control-noninteractive.fish \
+        --replace-fail '/bin/echo' '${lib.getExe' coreutils "echo"}'
+
+      substituteInPlace tests/checks/complete.fish \
+        --replace-fail '/bin/ls' '${lib.getExe' coreutils "ls"}'
+
+      # Several pexpect tests are flaky
+      # See https://github.com/fish-shell/fish-shell/issues/8789
+      rm tests/pexpects/exit_handlers.py
+      rm tests/pexpects/private_mode.py
+      rm tests/pexpects/history.py
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Tests use pkill/pgrep which are currently not built on Darwin
+      # See https://github.com/NixOS/nixpkgs/pull/103180
+      # and https://github.com/NixOS/nixpkgs/issues/141157
+      rm tests/pexpects/exit.py
+      rm tests/pexpects/job_summary.py
+      rm tests/pexpects/signals.py
+      rm tests/pexpects/fg.py
+    ''
+    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+      # This test seems to consistently fail on aarch64
+      rm tests/checks/cd.fish
+    '';
 
-  fish = stdenv.mkDerivation (finalAttrs: {
-    pname = "fish";
-    version = "4.0.0";
-
-    src = fetchFromGitHub {
-      owner = "fish-shell";
-      repo = "fish-shell";
-      tag = finalAttrs.version;
-      hash = "sha256-BLbL5Tj3FQQCOeX5TWXMaxCpvdzZtKe5dDQi66uU/BM=";
-    };
-
-    env = {
-      FISH_BUILD_VERSION = finalAttrs.version;
-      # Skip tests that are known to be flaky in CI
-      CI = 1;
-    };
-
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      inherit (finalAttrs) src;
-      hash = "sha256-j1HCj1iZ5ZV8nfMmJq5ggPD4s+5V8IretDdoz+G3wWU=";
-    };
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cargo
+    cmake
+    gettext
+    ninja
+    pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+    # Avoid warnings when building the manpages about HOME not being writable
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    libiconv
+    pcre2
+  ];
+
+  cmakeFlags =
+    [
+      "-DCMAKE_INSTALL_DOCDIR=${placeholder "doc"}/share/doc/fish"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DMAC_CODESIGN_ID=OFF"
+    ];
 
-    patches = [
-      # This test fails if the nix sandbox gets created on a filesystem that's
-      # mounted with the nosuid option.
-      ./disable_suid_test.patch
+  # Fish’s test suite needs to be able to look up process information and send signals.
+  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    (allow mach-lookup mach-task-name)
+    (allow signal (target children))
+  '';
 
-      # We don’t want to run `/usr/libexec/path_helper` on nix-darwin,
-      # as it pulls in paths not tracked in the system configuration
-      # and messes up the order of `$PATH`. Upstream are unfortunately
-      # unwilling to accept a change for this and have recommended that
-      # it should be a distro‐specific patch instead.
-      #
-      # See:
-      #
-      # * <https://github.com/LnL7/nix-darwin/issues/122>
-      # * <https://github.com/fish-shell/fish-shell/issues/7142>
-      ./nix-darwin-path.patch
-    ];
+  # The optional string is kind of an inelegant way to get fish to cross compile.
+  # Fish needs coreutils as a runtime dependency, and it gets put into
+  # CMAKE_PREFIX_PATH, which cmake uses to look up build time programs, so it
+  # was clobbering the PATH. It probably needs to be fixed at a lower level.
+  preConfigure =
+    ''
+      patchShebangs ./build_tools/git_version_gen.sh
+      patchShebangs ./tests/test_driver.py
+    ''
+    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+      export CMAKE_PREFIX_PATH=
+    '';
 
-    # Fix FHS paths in tests
-    postPatch =
-      ''
-        substituteInPlace src/builtins/tests/test_tests.rs \
-          --replace-fail '"/bin/ls"' '"${lib.getExe' coreutils "ls"}"'
-
-        substituteInPlace src/tests/highlight.rs \
-          --replace-fail '"/bin/echo"' '"${lib.getExe' coreutils "echo"}"' \
-          --replace-fail '"/bin/c"' '"${lib.getExe' coreutils "c"}"' \
-          --replace-fail '"/bin/ca"' '"${lib.getExe' coreutils "ca"}"' \
-          --replace-fail '/usr' '/'
-
-        substituteInPlace tests/checks/cd.fish \
-          --replace-fail '/bin/pwd' '${lib.getExe' coreutils "pwd"}'
-
-        substituteInPlace tests/checks/redirect.fish \
-          --replace-fail '/bin/echo' '${lib.getExe' coreutils "echo"}'
-
-        substituteInPlace tests/checks/vars_as_commands.fish \
-          --replace-fail '/usr/bin' '${coreutils}/bin'
-
-        substituteInPlace tests/checks/jobs.fish \
-          --replace-fail 'ps -o' '${lib.getExe' procps "ps"} -o' \
-          --replace-fail '/bin/echo' '${lib.getExe' coreutils "echo"}'
-
-        substituteInPlace tests/checks/job-control-noninteractive.fish \
-          --replace-fail '/bin/echo' '${lib.getExe' coreutils "echo"}'
-
-        substituteInPlace tests/checks/complete.fish \
-          --replace-fail '/bin/ls' '${lib.getExe' coreutils "ls"}'
-
-        # Several pexpect tests are flaky
-        # See https://github.com/fish-shell/fish-shell/issues/8789
-        rm tests/pexpects/exit_handlers.py
-        rm tests/pexpects/private_mode.py
-        rm tests/pexpects/history.py
-      ''
-      + lib.optionalString stdenv.hostPlatform.isDarwin ''
-        # Tests use pkill/pgrep which are currently not built on Darwin
-        # See https://github.com/NixOS/nixpkgs/pull/103180
-        # and https://github.com/NixOS/nixpkgs/issues/141157
-        rm tests/pexpects/exit.py
-        rm tests/pexpects/job_summary.py
-        rm tests/pexpects/signals.py
-        rm tests/pexpects/fg.py
-      ''
-      + lib.optionalString stdenv.hostPlatform.isAarch64 ''
-        # This test seems to consistently fail on aarch64
-        rm tests/checks/cd.fish
-      '';
-
-    outputs = [
-      "out"
-      "doc"
-    ];
+  # Required binaries during execution
+  propagatedBuildInputs = [
+    coreutils
+    gnugrep
+    gnused
+    groff
+    gettext
+  ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) man-db;
 
-    strictDeps = true;
-
-    nativeBuildInputs = [
-      cargo
-      cmake
-      gettext
-      ninja
-      pkg-config
-      rustc
-      rustPlatform.cargoSetupHook
-      # Avoid warnings when building the manpages about HOME not being writable
-      writableTmpDirAsHomeHook
-    ];
+  doCheck = true;
 
-    buildInputs = [
-      libiconv
-      pcre2
+  nativeCheckInputs =
+    [
+      coreutils
+      glibcLocales
+      (python3.withPackages (ps: [ ps.pexpect ]))
+      procps
+      sphinx
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # For the getconf command, used in default-setup-path.fish
+      darwin.system_cmds
     ];
 
-    cmakeFlags =
-      [
-        "-DCMAKE_INSTALL_DOCDIR=${placeholder "doc"}/share/doc/fish"
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        "-DMAC_CODESIGN_ID=OFF"
-      ];
-
-    # Fish’s test suite needs to be able to look up process information and send signals.
-    sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
-      (allow mach-lookup mach-task-name)
-      (allow signal (target children))
-    '';
+  checkTarget = "fish_run_tests";
+  preCheck = ''
+    export TERMINFO="${ncurses}/share/terminfo"
+  '';
 
-    # The optional string is kind of an inelegant way to get fish to cross compile.
-    # Fish needs coreutils as a runtime dependency, and it gets put into
-    # CMAKE_PREFIX_PATH, which cmake uses to look up build time programs, so it
-    # was clobbering the PATH. It probably needs to be fixed at a lower level.
-    preConfigure =
-      ''
-        patchShebangs ./build_tools/git_version_gen.sh
-        patchShebangs ./tests/test_driver.py
-      ''
-      + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-        export CMAKE_PREFIX_PATH=
-      '';
-
-    # Required binaries during execution
-    propagatedBuildInputs = [
-      coreutils
-      gnugrep
-      gnused
-      groff
-      gettext
-    ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) man-db;
-
-    doCheck = true;
-
-    nativeCheckInputs =
-      [
-        coreutils
-        glibcLocales
-        (python3.withPackages (ps: [ ps.pexpect ]))
-        procps
-        sphinx
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        # For the getconf command, used in default-setup-path.fish
-        darwin.system_cmds
-      ];
-
-    checkTarget = "fish_run_tests";
-    preCheck = ''
-      export TERMINFO="${ncurses}/share/terminfo"
-    '';
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
 
-    nativeInstallCheckInputs = [
-      versionCheckHook
-    ];
-    versionCheckProgramArg = [ "--version" ];
-    doInstallCheck = true;
+  # Ensure that we don't vendor libpcre2, but instead link against the one from nixpkgs
+  installCheckPhase = lib.optionalString (stdenv.hostPlatform.libc == "glibc") ''
+    runHook preInstallCheck
 
-    # Ensure that we don't vendor libpcre2, but instead link against the one from nixpkgs
-    installCheckPhase = lib.optionalString (stdenv.hostPlatform.libc == "glibc") ''
-      runHook preInstallCheck
+    echo "Checking that we don't vendor pcre2"
+    ldd "$out/bin/fish" | grep ${lib.getLib pcre2}
 
-      echo "Checking that we don't vendor pcre2"
-      ldd "$out/bin/fish" | grep ${lib.getLib pcre2}
+    runHook postInstallCheck
+  '';
 
-      runHook postInstallCheck
+  postInstall =
+    ''
+      substituteInPlace "$out/share/fish/functions/grep.fish" \
+        --replace-fail "command grep" "command ${lib.getExe gnugrep}"
+
+      substituteInPlace "$out/share/fish/functions/__fish_print_help.fish" \
+        --replace-fail "nroff" "${lib.getExe' groff "nroff"}"
+
+      substituteInPlace $out/share/fish/completions/{sudo.fish,doas.fish} \
+        --replace-fail "/usr/local/sbin /sbin /usr/sbin" ""
+    ''
+    + lib.optionalString usePython ''
+      cat > $out/share/fish/functions/__fish_anypython.fish <<EOF
+      function __fish_anypython
+          echo ${python3.interpreter}
+          return 0
+      end
+      EOF
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      for cur in $out/share/fish/functions/*.fish; do
+        substituteInPlace "$cur" \
+          --replace-quiet '/usr/bin/getent' '${lib.getExe getent}' \
+          --replace-quiet 'awk' '${lib.getExe' gawk "awk"}'
+      done
+      for cur in $out/share/fish/completions/*.fish; do
+        substituteInPlace "$cur" \
+          --replace-quiet 'awk' '${lib.getExe' gawk "awk"}'
+      done
+    ''
+    + lib.optionalString useOperatingSystemEtc ''
+      tee -a $out/etc/fish/config.fish < ${etcConfigAppendix}
+    ''
+    + ''
+      tee -a $out/share/fish/__fish_build_paths.fish < ${fishPreInitHooks}
     '';
 
-    postInstall =
-      ''
-        substituteInPlace "$out/share/fish/functions/grep.fish" \
-          --replace-fail "command grep" "command ${lib.getExe gnugrep}"
-
-        substituteInPlace "$out/share/fish/functions/__fish_print_help.fish" \
-          --replace-fail "nroff" "${lib.getExe' groff "nroff"}"
-
-        substituteInPlace $out/share/fish/completions/{sudo.fish,doas.fish} \
-          --replace-fail "/usr/local/sbin /sbin /usr/sbin" ""
-      ''
-      + lib.optionalString usePython ''
-        cat > $out/share/fish/functions/__fish_anypython.fish <<EOF
-        function __fish_anypython
-            echo ${python3.interpreter}
-            return 0
-        end
-        EOF
-      ''
-      + lib.optionalString stdenv.hostPlatform.isLinux ''
-        for cur in $out/share/fish/functions/*.fish; do
-          substituteInPlace "$cur" \
-            --replace-quiet '/usr/bin/getent' '${lib.getExe getent}' \
-            --replace-quiet 'awk' '${lib.getExe' gawk "awk"}'
-        done
-        for cur in $out/share/fish/completions/*.fish; do
-          substituteInPlace "$cur" \
-            --replace-quiet 'awk' '${lib.getExe' gawk "awk"}'
-        done
-      ''
-      + lib.optionalString useOperatingSystemEtc ''
-        tee -a $out/etc/fish/config.fish < ${etcConfigAppendix}
-      ''
-      + ''
-        tee -a $out/share/fish/__fish_build_paths.fish < ${fishPreInitHooks}
-      '';
-
-    meta = with lib; {
-      description = "Smart and user-friendly command line shell";
-      homepage = "https://fishshell.com/";
-      changelog = "https://github.com/fish-shell/fish-shell/releases/tag/${version}";
-      license = licenses.gpl2Only;
-      platforms = platforms.unix;
-      maintainers = with maintainers; [
-        adamcstephens
-        cole-h
-        winter
-        sigmasquadron
-      ];
-      mainProgram = "fish";
-    };
-
-    passthru = {
-      shellPath = "/bin/fish";
-      tests = {
-        nixos = lib.optionalAttrs stdenv.hostPlatform.isLinux nixosTests.fish;
-
-        # Test the fish_config tool by checking the generated splash page.
-        # Since the webserver requires a port to run, it is not started.
-        fishConfig =
-          let
-            fishScript = writeText "test.fish" ''
-              set -x __fish_bin_dir ${fish}/bin
-              echo $__fish_bin_dir
-              cp -r ${fish}/share/fish/tools/web_config/* .
-              chmod -R +w *
-
-              # if we don't set `delete=False`, the file will get cleaned up
-              # automatically (leading the test to fail because there's no
-              # tempfile to check)
-              ${lib.getExe gnused} -e 's@delete=True,@delete=False,@' -i webconfig.py
-
-              # we delete everything after the fileurl is assigned
-              ${lib.getExe gnused} -e '/fileurl =/q' -i webconfig.py
-              echo "print(fileurl)" >> webconfig.py
-
-              # and check whether the message appears on the page
-              # cannot test the http server because it needs a localhost port
-              cat (${python3}/bin/python ./webconfig.py \
-                | tail -n1 | ${lib.getExe gnused} -e 's|file://||' \
-              ) | ${lib.getExe gnugrep} -q 'a href="http://localhost.*Start the Fish Web config'
-            '';
-          in
-          runCommand "test-web-config" { } ''
-            HOME=$(mktemp -d)
-            ${fish}/bin/fish ${fishScript} && touch $out
+  meta = with lib; {
+    description = "Smart and user-friendly command line shell";
+    homepage = "https://fishshell.com/";
+    changelog = "https://github.com/fish-shell/fish-shell/releases/tag/${version}";
+    license = licenses.gpl2Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      adamcstephens
+      cole-h
+      winter
+      sigmasquadron
+    ];
+    mainProgram = "fish";
+  };
+
+  passthru = {
+    shellPath = "/bin/fish";
+    tests = {
+      nixos = lib.optionalAttrs stdenv.hostPlatform.isLinux nixosTests.fish;
+
+      # Test the fish_config tool by checking the generated splash page.
+      # Since the webserver requires a port to run, it is not started.
+      fishConfig =
+        let
+          fishScript = writeText "test.fish" ''
+            set -x __fish_bin_dir ${finalAttrs.finalPackage}/bin
+            echo $__fish_bin_dir
+            cp -r ${finalAttrs.finalPackage}/share/fish/tools/web_config/* .
+            chmod -R +w *
+
+            # if we don't set `delete=False`, the file will get cleaned up
+            # automatically (leading the test to fail because there's no
+            # tempfile to check)
+            ${lib.getExe gnused} -e 's@delete=True,@delete=False,@' -i webconfig.py
+
+            # we delete everything after the fileurl is assigned
+            ${lib.getExe gnused} -e '/fileurl =/q' -i webconfig.py
+            echo "print(fileurl)" >> webconfig.py
+
+            # and check whether the message appears on the page
+            # cannot test the http server because it needs a localhost port
+            cat (${python3}/bin/python ./webconfig.py \
+              | tail -n1 | ${lib.getExe gnused} -e 's|file://||' \
+            ) | ${lib.getExe gnugrep} -q 'a href="http://localhost.*Start the Fish Web config'
           '';
-      };
-      updateScript = nix-update-script { };
+        in
+        runCommand "test-web-config" { } ''
+          HOME=$(mktemp -d)
+          ${finalAttrs.finalPackage}/bin/fish ${fishScript} && touch $out
+        '';
     };
-  });
-in
-fish
+    updateScript = nix-update-script { };
+  };
+})
