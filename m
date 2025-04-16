From: "0x5a4" <1444@wienstroer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-classroom: init at 0.1.14
Date: Wed, 16 Apr 2025 12:51:00 +0000
Message-ID: <399196.patch.1aa67c9db1d0@nixpkgs.nixlore.dev>
In-Reply-To: <399196@nixpkgs.nixlore.dev>
References: <399196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399196/commits/1aa67c9db1d01fc35a262342d742652e5439024d
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-classroom/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-classroom/package.nix

diff --git a/pkgs/by-name/gh/gh-classroom/package.nix b/pkgs/by-name/gh/gh-classroom/package.nix
new file mode 100644
index 000000000000..910e31d7f12f
--- /dev/null
+++ b/pkgs/by-name/gh/gh-classroom/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+  installShellFiles,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gh-classroom";
+  version = "0.1.14";
+
+  src = fetchFromGitHub {
+    owner = "github";
+    repo = "gh-classroom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h9j8B/MGZ4JJOJRj41IIQ9trQJZ4oqvT6ee9lc0P4oo=";
+  };
+
+  vendorHash = "sha256-UFV3KiRnefrdOwRsHQeo8mx8Z+sI1Rk5yu3jdZxUHxo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd gh-classroom \
+        --bash <(${emulator} $out/bin/gh-classroom --bash-completion) \
+        --fish <(${emulator} $out/bin/gh-classroom --fish-completion) \
+        --zsh <(${emulator} $out/bin/gh-classroom --zsh-completion)
+    ''
+  );
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/github/gh-classroom";
+    description = "Extension for the GitHub CLI, that enhances it for educators using GitHub classroom";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _0x5a4 ];
+    mainProgram = "gh-classroom";
+  };
+})
