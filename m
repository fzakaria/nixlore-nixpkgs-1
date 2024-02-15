From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tritty: init at 1.0.1
Date: Thu, 15 Feb 2024 16:42:17 +0000
Message-ID: <289098.patch.31da8a785e9b@nixpkgs.nixlore.dev>
In-Reply-To: <289098@nixpkgs.nixlore.dev>
References: <289098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289098/commits/31da8a785e9b1e33c5a1a2081c7d0a9eb56ef7ad
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tritty/package.nix      | 52 ++++++++++++++++++++++++
 pkgs/by-name/tr/tritty/tests/simple.nix | 53 +++++++++++++++++++++++++
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/tr/tritty/package.nix
 create mode 100644 pkgs/by-name/tr/tritty/tests/simple.nix

diff --git a/pkgs/by-name/tr/tritty/package.nix b/pkgs/by-name/tr/tritty/package.nix
new file mode 100644
index 000000000000..d385a54e7f7b
--- /dev/null
+++ b/pkgs/by-name/tr/tritty/package.nix
@@ -0,0 +1,52 @@
+{
+  callPackage,
+  fetchFromCodeberg,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tritty";
+  version = "1.0.1";
+  src = fetchFromCodeberg {
+    owner = "sjmulder";
+    repo = "trickle";
+    tag = finalAttrs.version;
+    hash = "sha256-L8iYXM1GpmWcuQ1FV1cdWYVLGc1PoJbhBCM4DM8X3e4=";
+  };
+  makeFlags = [
+    "PREFIX=${builtins.placeholder "out"}"
+    "MANPREFIX=${builtins.placeholder "out"}/share/man"
+  ];
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  passthru = {
+    tests = {
+      simple = callPackage ./tests/simple.nix { tritty = finalAttrs.finalPackage; };
+    };
+  };
+
+  meta = {
+    description = "Slow pipe and terminal";
+    license = lib.licenses.bsd2;
+    homepage = "https://codeberg.org/sjmulder/trickle#readme";
+    changelog = "https://codeberg.org/sjmulder/trickle/src/tag/${finalAttrs.src.tag}/CHANGES.md";
+    # Arguably upstream would pick trickle as the main program, but since our
+    # package attribute is tritty (see longDescription), we pick tritty instead.
+    mainProgram = "tritty";
+    longDescription = ''
+      This package provides two programs: trickle and tritty.
+
+      trickle is used as part of a shell pipeline and has very low throughput, hence the name: data trickles through the pipe.
+
+      tritty ("trickle tty") spawns an interactive subterminal with very low throughput. It simulates the experience of using a terminal over a slow connection.
+
+      This is useful for testing the robustness and efficiency of terminal applications. It can uncover problems such as excessive redraws of progress bars, or other inefficient use of the terminal.
+
+      Note that upstream names the package "trickle", but that name was already taken by another package in Nixpkgs.
+    '';
+    maintainers = with lib.maintainers; [ roberth ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/tr/tritty/tests/simple.nix b/pkgs/by-name/tr/tritty/tests/simple.nix
new file mode 100644
index 000000000000..bdac7c5a0a88
--- /dev/null
+++ b/pkgs/by-name/tr/tritty/tests/simple.nix
@@ -0,0 +1,53 @@
+{
+  expect,
+  runCommand,
+  tritty,
+}:
+
+runCommand "tritty-tests-simple"
+  {
+    nativeBuildInputs = [
+      expect
+      tritty
+    ];
+    passAsFile = [ "expectScript" ];
+    expectScript = ''
+      # 200 bytes per second
+      spawn "tritty" "-b" "1600"
+      proc abort_timeout { } { send_user "Timeout!" ; exit 2 }
+      proc abort_eof { } { send_user "End of file!" ; exit 2 }
+      expect_before timeout abort_timeout
+      expect_before eof abort_eof
+      set timeout 60
+
+      expect "\$"
+      # some 1400 bytes worth of output
+      send "for i in 1 2 3 4 5 6 7 8 9 10; do echo 'some output, so that the total number of bytes in this test is a bit more predictable, which helps with the assertion about time at the end'; done\r"
+      expect "\$"
+      send "echo -n he; echo llo\r"
+      expect "hello"
+      send "exit\r"
+      expect "exit"
+
+      # unset eof handler
+      expect_before eof { }
+      expect eof
+    '';
+  }
+  ''
+    (
+      set -x
+      [[ hello == "$(echo hello | trickle)" ]]
+    )
+    start=$(date +%s)
+    expect $expectScriptPath
+    end=$(date +%s)
+    echo "Test took $((end - start)) seconds"
+    (
+      set -x
+      # 1400 bytes at 200 bytes per second should take at least 7 seconds,
+      # even without the start/stop bit overhead since 1.0.1.
+      [[ $((end - start)) -ge 7 ]]
+    )
+    touch $out
+  ''
