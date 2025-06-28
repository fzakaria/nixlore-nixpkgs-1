From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.compress: init at 0.2.7-unstable-15-06-2025
Date: Sat, 28 Jun 2025 22:49:28 +0000
Message-ID: <420876.patch.cb8da78fd80f@nixpkgs.nixlore.dev>
In-Reply-To: <420876@nixpkgs.nixlore.dev>
References: <420876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420876/commits/cb8da78fd80ff224000cbbe0153ac9fd731340b0
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/compress.nix | 36 ++++++++++++++++++++++++
 pkgs/shells/nushell/plugins/default.nix  |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/shells/nushell/plugins/compress.nix

diff --git a/pkgs/shells/nushell/plugins/compress.nix b/pkgs/shells/nushell/plugins/compress.nix
new file mode 100644
index 000000000000..fad323edb679
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/compress.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_compress";
+  version = "0.2.7-unstable-15-06-2025";
+
+  src = fetchFromGitHub {
+    owner = "yybit";
+    repo = "nu_plugin_compress";
+    rev = "bc75b1b7758a88379eb0b162b8bd6185a05c82a2";
+    hash = "sha256-PSN82Di3v5J6ulJpSI1bKfKFQgBVC6HV7m+KwW76JGI=";
+  };
+
+  cargoHash = "sha256-ld6vqNs7p5ri3d6//mLA5+hrrhGFR8yA6f8hLFOx7R8=";
+
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "${lib.head (lib.splitString "-" finalAttrs.version)}"' 'version = "${finalAttrs.version}"'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin for compression and decompression";
+    mainProgram = "nu_plugin_compress";
+    homepage = "https://github.com/yybit/nu_plugin_compress";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ timon ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index df15b6aadd15..ddba24a72606 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -58,6 +58,7 @@ lib.makeScope newScope (
         skim = callPackage ./skim.nix { };
         semver = callPackage ./semver.nix { };
         hcl = callPackage ./hcl.nix { };
+        compress = callPackage ./compress.nix { };
       }
       // lib.optionalAttrs config.allowAliases {
         regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
