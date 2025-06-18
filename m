From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lstr: init at 0.2.0
Date: Wed, 18 Jun 2025 14:44:06 +0000
Message-ID: <417878.patch.463d6bae2547@nixpkgs.nixlore.dev>
In-Reply-To: <417878@nixpkgs.nixlore.dev>
References: <417878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417878/commits/463d6bae25477951f517d5984381b3fadbaac091
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As featured on Hacker News: https://news.ycombinator.com/item?id=44306041

I think it's neat.
---
 pkgs/by-name/ls/lstr/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ls/lstr/package.nix

diff --git a/pkgs/by-name/ls/lstr/package.nix b/pkgs/by-name/ls/lstr/package.nix
new file mode 100644
index 000000000000..6d9a25de4fe8
--- /dev/null
+++ b/pkgs/by-name/ls/lstr/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  gitMinimal,
+  libgit2,
+  openssl,
+  versionCheckHook,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lstr";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "bgreenwell";
+    repo = "lstr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Bg2tJYnXpJQasmcRv+ZIZAVteKUCuTgFKVRHw1CCiAQ=";
+  };
+
+  cargoHash = "sha256-KlO/Uz9UPea4DFC6U4hvn4kOWSzUmYmckw+IUstcmeQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libgit2
+    openssl
+    zlib
+  ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  meta = {
+    description = "Fast, minimalist directory tree viewer written in Rust";
+    homepage = "https://github.com/bgreenwell/lstr";
+    changelog = "https://github.com/bgreenwell/lstr/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philiptaron ];
+    mainProgram = "lstr";
+  };
+})
