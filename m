From: "Alden Parker" <ajparker1401@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.emoji: init at 0.13.0
Date: Fri, 13 Jun 2025 04:17:19 +0000
Message-ID: <416330.patch.8e0e2623c5c1@nixpkgs.nixlore.dev>
In-Reply-To: <416330@nixpkgs.nixlore.dev>
References: <416330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416330/commits/8e0e2623c5c1cee36af6964afd05d2ac3e153092
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/default.nix |  1 +
 pkgs/shells/nushell/plugins/emoji.nix   | 39 +++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/shells/nushell/plugins/emoji.nix

diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index d689e49b43e1..8a3052a1c26d 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -23,6 +23,7 @@ lib.makeScope newScope (
     skim = callPackage ./skim.nix { };
     semver = callPackage ./semver.nix { };
     hcl = callPackage ./hcl.nix { };
+    emoji = callPackage ./emoji.nix { };
   }
   // lib.optionalAttrs config.allowAliases {
     regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
diff --git a/pkgs/shells/nushell/plugins/emoji.nix b/pkgs/shells/nushell/plugins/emoji.nix
new file mode 100644
index 000000000000..a6ebdcb275aa
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/emoji.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+  fetchFromGitHub,
+}:
+
+let
+  version = "0.13.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "nu_plugin_emoji";
+  inherit version;
+
+  src = fetchFromGitHub {
+    repo = "nu_plugin_emoji";
+    owner = "fdncred";
+    tag = "v${version}";
+    hash = "sha256-PC6ALLp/PWDbtoxMfx3JuEJXvRm1a49k7+I1L0sDdN8=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-BFWFmTQvqJXUZ2bYBsVNt6ErkCAls0R5HMah7VWZcCQ=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin that makes finding and printing emojis easy";
+    mainProgram = "nu_plugin_emoji";
+    homepage = "https://github.com/fdncred/nu_plugin_emoji";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aldenparker ];
+    platforms = lib.platforms.all;
+  };
+}
