From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] citron-emu: init at 0.6.1
Date: Fri, 02 May 2025 21:45:48 +0000
Message-ID: <403752.patch.b8736f5a590c@nixpkgs.nixlore.dev>
In-Reply-To: <403752@nixpkgs.nixlore.dev>
References: <403752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403752/commits/b8736f5a590c4b46b44b84730841684e6844a6dc
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/yuzu/default.nix | 59 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  1 +
 2 files changed, 60 insertions(+)

diff --git a/pkgs/applications/emulators/yuzu/default.nix b/pkgs/applications/emulators/yuzu/default.nix
index a6bd45c02d94..ff5bcd66a35f 100644
--- a/pkgs/applications/emulators/yuzu/default.nix
+++ b/pkgs/applications/emulators/yuzu/default.nix
@@ -1,6 +1,9 @@
 {
   callPackage,
+  fetchFromGitLab,
+  fetchpatch,
   fetchFromGitea,
+  fmt_11,
 }:
 
 {
@@ -27,4 +30,60 @@
     ];
     homepage = "http://vub63vv26q6v27xzv2dtcd25xumubshogm67yrpaz2rculqxs7jlfqad.onion/torzu-emu/torzu";
   };
+
+  citron-emu = callPackage ./generic.nix (
+    let
+      version = "0.6.1";
+    in
+    {
+      forkName = "citron";
+      inherit version;
+      source = fetchFromGitLab {
+        domain = "git.citron-emu.org";
+        owner = "citron";
+        repo = "emu";
+        rev = "v${version}-canary-refresh";
+        hash = "sha256-ZQ6k/9e1ZwUXqc5h3dnza27LtpUtQY4eUjeMtX3+in8=";
+        # Submodules are fixed in master until a new tag is out apply fix manually
+        leaveDotGit = true;
+        nativeBuildInputs = [
+          git
+          dos2unix
+        ];
+        postFetch = ''
+          pushd $out
+          # Git won't allow working on submodules otherwise...
+          git restore --staged .
+
+          cp .gitmodules{,.bak}
+
+          substituteInPlace .gitmodules \
+            --replace-fail git.citron-emu.org/Citron github.com/yuzu-mirror
+
+          git submodule update --init --recursive -j ''${NIX_BUILD_CORES:-1} --progress --depth 1 --checkout --force
+
+          mv .gitmodules{.bak,}
+
+          # Remove .git dirs
+          find . -name .git -type f -exec rm -rf {} +
+          rm -rf .git/
+          popd
+        '';
+      };
+      patches = [
+        # Add explicit cast for CRC checksum value
+        ./fix-udp-protocol.patch
+        # Use specific boost::asio includes and update to modern io_context
+        (fetchpatch {
+          url = "https://git.citron-emu.org/citron/emu/-/commit/21ca0b31191c4af56a78576c502e8382b4c128b4.patch";
+          hash = "sha256-DkCGjeNYjCA7RdB+hBRXuHL8Ckjb+IgWbZ13leQZUF0=";
+        })
+      ];
+      cmakeFlagsPrefix = "CITRON";
+      udevFileName = "72-citron-input.rules";
+      fmt = fmt_11;
+      homepage = "https://git.citron-emu.org/citron/emu/-/releases";
+      mainProgram = "citron";
+    }
+  );
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddf3bd53ed8e..f7bcc6d840f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16860,6 +16860,7 @@ with pkgs;
   yamale = with python3Packages; toPythonApplication yamale;
 
   inherit (callPackage ../applications/emulators/yuzu { })
+    citron-emu
     torzu
     ;
 
