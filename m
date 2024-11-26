From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lla: init at 0.2.9
Date: Tue, 26 Nov 2024 13:53:01 +0000
Message-ID: <359293.patch.6d53ec21a026@nixpkgs.nixlore.dev>
In-Reply-To: <359293@nixpkgs.nixlore.dev>
References: <359293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359293/commits/6d53ec21a0267c9b9ae39b7633bec6b9c06e2dfa
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lla/package.nix | 52 +++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ll/lla/package.nix

diff --git a/pkgs/by-name/ll/lla/package.nix b/pkgs/by-name/ll/lla/package.nix
new file mode 100644
index 000000000000..1cf6fe437eae
--- /dev/null
+++ b/pkgs/by-name/ll/lla/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  versionCheckHook,
+  nix-update-script,
+}:
+let
+  version = "0.2.9";
+in
+rustPlatform.buildRustPackage {
+  pname = "lla";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "triyanox";
+    repo = "lla";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bemu4MuZYmn6LDIGxCAxIuS78alz8UE6qHhLoxtZSUk=";
+  };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  cargoHash = "sha256-sjJUG32jchAG/q4y649PyTJ2kqjT+0COSvO2QM6GnV0=";
+
+  cargoBuildFlags = [ "--workspace" ];
+
+  postFixup = ''
+    wrapProgram $out/bin/lla \
+      --add-flags "--plugins-dir $out/lib"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern alternative to ls";
+    longDescription = ''
+      `lla` is a high-performance, extensible alternative to the traditional ls command, written in Rust.
+      It offers enhanced functionality, customizable output, and a plugin system for extended capabilities.
+    '';
+    homepage = "https://github.com/triyanox/lla";
+    changelog = "https://github.com/triyanox/lla/blob/refs/tags/v${version}/CHANGELOG.md";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+    platforms = lib.platforms.unix;
+    mainProgram = "lla";
+  };
+}
