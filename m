From: "Merlin Humml" <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.file: init at 0.13.0
Date: Tue, 22 Oct 2024 07:18:43 +0000
Message-ID: <350416.patch.e6e01142e2a2@nixpkgs.nixlore.dev>
In-Reply-To: <350416@nixpkgs.nixlore.dev>
References: <350416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350416/commits/e6e01142e2a25bbef8c850b7817bb27cf035d8fa
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/default.nix |  1 +
 pkgs/shells/nushell/plugins/file.nix    | 48 +++++++++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/shells/nushell/plugins/file.nix

diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index ada3fb0f1bcd..9f6f64f87af6 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -10,6 +10,7 @@ lib.makeScope newScope (self: with self; {
   highlight = callPackage ./highlight.nix { inherit IOKit Foundation; };
   dbus = callPackage ./dbus.nix { inherit dbus; nushell_plugin_dbus = self.dbus; };
   skim = callPackage ./skim.nix { inherit IOKit CoreFoundation; };
+  file = callPackage ./file.nix { inherit IOKit CoreFoundation; };
 } // lib.optionalAttrs config.allowAliases {
   regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
 })
diff --git a/pkgs/shells/nushell/plugins/file.nix b/pkgs/shells/nushell/plugins/file.nix
new file mode 100644
index 000000000000..5f74c125d103
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/file.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+  fetchFromGitHub,
+  CoreFoundation,
+  IOKit,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nushell_plugin_file";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    repo = "nu_plugin_file";
+    owner = "fdncred";
+    tag = "v${version}";
+    hash = "sha256-cMDkhNPIfkJb01fBSt2fCCdg/acdzak66qMRp0zuJzc=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-s2Sw8NDVJZoZsnNeGGCXb64WFb3ivO9TxBYFcjLVOZI=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    CoreFoundation
+    IOKit
+  ];
+  cargoBuildFlags = [ "--package nu_plugin_file" ];
+
+  checkPhase = ''
+    cargo test
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A nushell plugin that will inspect a file and return information based on it's magic number.";
+    mainProgram = "nu_plugin_file";
+    homepage = "https://github.com/fdncred/nu_plugin_file";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.mgttlinger ];
+    platforms = lib.platforms.all;
+    changelog = "https://github.com/fdncred/nu_plugin_file/releases/tag/v${version}/CHANGELOG.md";
+  };
+}
