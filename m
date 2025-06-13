From: "Alden Parker" <ajparker1401@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.clipboard: init at 0.104.0
Date: Fri, 13 Jun 2025 04:20:03 +0000
Message-ID: <416333.patch.f8a0d0c5c913@nixpkgs.nixlore.dev>
In-Reply-To: <416333@nixpkgs.nixlore.dev>
References: <416333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416333/commits/f8a0d0c5c913be7c7ea801f5fd95e5ba83b6c013
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/clipboard.nix | 43 +++++++++++++++++++++++
 pkgs/shells/nushell/plugins/default.nix   |  1 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/shells/nushell/plugins/clipboard.nix

diff --git a/pkgs/shells/nushell/plugins/clipboard.nix b/pkgs/shells/nushell/plugins/clipboard.nix
new file mode 100644
index 000000000000..cb94d367bf41
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/clipboard.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "nushell_plugin_clipboard";
+  version = "0.104.0-unstable-2025-05-05";
+
+  src = fetchFromGitHub {
+    repo = "nu_plugin_clipboard";
+    owner = "FMotalleb";
+    rev = "0f91062388d5bc3346325f6029c5fa3691715a76"; # No tag for nushell 0.104.0
+    hash = "sha256-JUjZlWx2RtphrZhSX4Fgb8r9Y1kxs3HNt4CyuxpiDcA=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-d0jmzKme0yZl9j/pgcZXYSUjUHZ7SaWM22Im1zcph2s=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+  cargoBuildFlags = [ "--features use-wayland" ]; # Needed on wayland, will still be compatable with x11
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin for interacting with the clipboard";
+    longDescription = ''
+      NOTE: Turning off the daemon may be needed for copy to work.
+      More info can be found at the project's github.
+      Issue mentioning the problem: https://github.com/FMotalleb/nu_plugin_clipboard/issues/1
+      Project readme mentions the mitigation: https://github.com/FMotalleb/nu_plugin_clipboard
+    '';
+    mainProgram = "nu_plugin_clipboard";
+    homepage = "https://github.com/FMotalleb/nu_plugin_clipboard";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aldenparker ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index d689e49b43e1..3b1bb7306303 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -23,6 +23,7 @@ lib.makeScope newScope (
     skim = callPackage ./skim.nix { };
     semver = callPackage ./semver.nix { };
     hcl = callPackage ./hcl.nix { };
+    clipboard = callPackage ./clipboard.nix { };
   }
   // lib.optionalAttrs config.allowAliases {
     regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
