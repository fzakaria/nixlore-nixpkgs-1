From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciinema_3: init at 3.0.0-rc.3
Date: Fri, 15 Nov 2024 01:49:36 +0000
Message-ID: <356056.patch.27f056310829@nixpkgs.nixlore.dev>
In-Reply-To: <356056@nixpkgs.nixlore.dev>
References: <356056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356056/commits/27f056310829ffa15a1577dece471efb68457816
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciinema_3/package.nix | 62 +++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/as/asciinema_3/package.nix

diff --git a/pkgs/by-name/as/asciinema_3/package.nix b/pkgs/by-name/as/asciinema_3/package.nix
new file mode 100644
index 000000000000..90a871018c8a
--- /dev/null
+++ b/pkgs/by-name/as/asciinema_3/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  rustPlatform,
+  testers,
+}:
+
+let
+  self = rustPlatform.buildRustPackage {
+    pname = "asciinema";
+    version = "3.0.0-rc.3";
+
+    src = fetchFromGitHub {
+      name = "asciinema-source-${self.version}";
+      owner = "asciinema";
+      repo = "asciinema";
+      rev = "v${self.version}";
+      hash = "sha256-TYJ17uVj8v1u630MTb033h0X3aYRXY9d89GjAxG8muk=";
+    };
+
+    cargoHash = "sha256-CYDy0CedwG/ThTV+XOfOg8ncxF3tdTEGakmu4MXfiE4=";
+
+    nativeCheckInputs = [ python3 ];
+
+    checkFlags = [
+      # ---- pty::tests::exec_quick stdout ----
+      # thread 'pty::tests::exec_quick' panicked at src/pty.rs:494:10:
+      # called `Result::unwrap()` on an `Err` value: EBADF: Bad file number
+      "--skip=pty::tests::exec_quick"
+    ];
+
+    strictDeps = true;
+
+    passthru = {
+      tests.version = testers.testVersion {
+        package = self;
+        command = "asciinema --version";
+      };
+    };
+
+    meta = {
+      homepage = "https://asciinema.org/";
+      description = "Terminal session recorder and the best companion of asciinema.org";
+      longDescription = ''
+        asciinema is a suite of tools for recording, replaying, and sharing
+        terminal sessions. It is free and open-source software (FOSS), created
+        by Marcin Kulik.
+
+        Its typical use cases include creating tutorials, demonstrating
+        command-line tools, and sharing reproducible bug reports. It focuses on
+        simplicity and interoperability, which makes it a popular choice among
+        computer users working with the command-line, such as developers or
+        system administrators.
+      '';
+      license = with lib.licenses; [ gpl3Plus ];
+      mainProgram = "asciinema";
+      maintainers = with lib.maintainers; [ jiriks74 ];
+    };
+  };
+in
+self
