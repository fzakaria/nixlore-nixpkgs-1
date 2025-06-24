From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tracexec: Use cargo-wrapper, rec -> finalAttrs
Date: Tue, 24 Jun 2025 19:50:25 +0000
Message-ID: <419668.patch.a604286ea87c@nixpkgs.nixlore.dev>
In-Reply-To: <419668@nixpkgs.nixlore.dev>
References: <419668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419668/commits/a604286ea87c45b51bea7f7b2cb638782f2f6ab5
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracexec/package.nix | 136 +++++++++++++--------------
 1 file changed, 68 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
index 77f12a8e20bc..4607955fc8a6 100644
--- a/pkgs/by-name/tr/tracexec/package.nix
+++ b/pkgs/by-name/tr/tracexec/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
-  cargo-about,
   nix-update-script,
   pkg-config,
   libbpf,
@@ -13,84 +12,85 @@
   clang,
 }:
 
-rustPlatform.buildRustPackage rec {
-  pname = "tracexec";
-  version = "0.12.0";
+rustPlatform.buildRustPackage.override
+  (old: { cargo = old.cargo.withCommands (c: [ c.cargo-about ]); })
+  (finalAttrs: {
+    pname = "tracexec";
+    version = "0.12.0";
 
-  src = fetchFromGitHub {
-    owner = "kxxt";
-    repo = "tracexec";
-    tag = "v${version}";
-    hash = "sha256-j1zgHDO5bmJAXi9KvkHqenm/QfM9DmD9yNqF6TxJ9sY=";
-  };
+    src = fetchFromGitHub {
+      owner = "kxxt";
+      repo = "tracexec";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-j1zgHDO5bmJAXi9KvkHqenm/QfM9DmD9yNqF6TxJ9sY=";
+    };
 
-  # remove if updating to rust 1.85
-  postPatch = ''
-    substituteInPlace Cargo.toml \
-      --replace-fail "[package]" ''$'cargo-features = ["edition2024"]\n[package]' \
-      --replace-fail 'rust-version = "1.85"' ""
-  '';
+    # remove if updating to rust 1.85
+    postPatch = ''
+      substituteInPlace Cargo.toml \
+        --replace-fail "[package]" ''$'cargo-features = ["edition2024"]\n[package]' \
+        --replace-fail 'rust-version = "1.85"' ""
+    '';
 
-  # remove if updating to rust 1.85
-  env.RUSTC_BOOTSTRAP = 1;
+    # remove if updating to rust 1.85
+    env.RUSTC_BOOTSTRAP = 1;
 
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-XuuLuIeD/S60by/hg1fR+ML3PtIyX9JNrEvgGzI3UiM=";
+    useFetchCargoVendor = true;
+    cargoHash = "sha256-XuuLuIeD/S60by/hg1fR+ML3PtIyX9JNrEvgGzI3UiM=";
 
-  hardeningDisable = [ "zerocallusedregs" ];
+    hardeningDisable = [ "zerocallusedregs" ];
 
-  nativeBuildInputs = [
-    cargo-about
-    pkg-config
-    clang
-  ];
+    nativeBuildInputs = [
+      pkg-config
+      clang
+    ];
 
-  buildInputs = [
-    libbpf
-    elfutils
-    libseccomp
-    zlib
-  ];
+    buildInputs = [
+      libbpf
+      elfutils
+      libseccomp
+      zlib
+    ];
 
-  cargoBuildFlags =
-    [
-      "--no-default-features"
-      "--features=recommended"
-    ]
-    # Remove RiscV64 specialisation when this is fixed:
-    # * https://github.com/NixOS/nixpkgs/pull/310158#pullrequestreview-2046944158
-    # * https://github.com/rust-vmm/seccompiler/pull/72
-    ++ lib.optional stdenv.hostPlatform.isRiscV64 "--no-default-features";
+    cargoBuildFlags =
+      [
+        "--no-default-features"
+        "--features=recommended"
+      ]
+      # Remove RiscV64 specialisation when this is fixed:
+      # * https://github.com/NixOS/nixpkgs/pull/310158#pullrequestreview-2046944158
+      # * https://github.com/rust-vmm/seccompiler/pull/72
+      ++ lib.optional stdenv.hostPlatform.isRiscV64 "--no-default-features";
 
-  preBuild = ''
-    sed -i '1ino-clearly-defined = true' about.toml  # disable network requests
-    cargo about generate --config about.toml -o THIRD_PARTY_LICENSES.HTML about.hbs
-  '';
+    preBuild = ''
+      sed -i '1ino-clearly-defined = true' about.toml  # disable network requests
+      cargo about generate --config about.toml -o THIRD_PARTY_LICENSES.HTML about.hbs
+    '';
 
-  checkFlags = [
-    "--skip=cli::test::log_mode_without_args_works" # `Permission denied` (needs `CAP_SYS_PTRACE`)
-  ];
+    checkFlags = [
+      "--skip=cli::test::log_mode_without_args_works" # `Permission denied` (needs `CAP_SYS_PTRACE`)
+    ];
 
-  postInstall = ''
-    # Remove test binaries (e.g. `empty-argv`, `corrupted-envp`) and only retain `tracexec`
-    find "$out/bin" -type f \! -name tracexec -print0 | xargs -0 rm -v
+    postInstall = ''
+      # Remove test binaries (e.g. `empty-argv`, `corrupted-envp`) and only retain `tracexec`
+      find "$out/bin" -type f \! -name tracexec -print0 | xargs -0 rm -v
 
-    install -Dm644 LICENSE -t "$out/share/licenses/tracexec/"
-    install -Dm644 THIRD_PARTY_LICENSES.HTML -t "$out/share/licenses/tracexec/"
-  '';
+      install -Dm644 LICENSE -t "$out/share/licenses/tracexec/"
+      install -Dm644 THIRD_PARTY_LICENSES.HTML -t "$out/share/licenses/tracexec/"
+    '';
 
-  passthru.updateScript = nix-update-script { };
+    passthru.updateScript = nix-update-script { };
 
-  meta = {
-    changelog = "https://github.com/kxxt/tracexec/blob/v${version}/CHANGELOG.md";
-    description = "Small utility for tracing execve{,at} and pre-exec behavior";
-    homepage = "https://github.com/kxxt/tracexec";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "tracexec";
-    maintainers = with lib.maintainers; [
-      fpletz
-      nh2
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
+    meta = {
+      changelog = "https://github.com/kxxt/tracexec/blob/v${finalAttrs.version}/CHANGELOG.md";
+      description = "Small utility for tracing execve{,at} and pre-exec behavior";
+      homepage = "https://github.com/kxxt/tracexec";
+      license = lib.licenses.gpl2Plus;
+      mainProgram = "tracexec";
+      maintainers = with lib.maintainers; [
+        fpletz
+        nh2
+      ];
+      platforms = lib.platforms.linux;
+    };
+  })
