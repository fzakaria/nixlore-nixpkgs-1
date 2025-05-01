From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] korrect: init at 0.1.3
Date: Thu, 01 May 2025 19:49:19 +0000
Message-ID: <403417.patch.7a550016fe7a@nixpkgs.nixlore.dev>
In-Reply-To: <403417@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417/commits/7a550016fe7a24fab5f38cacc2ad7ffc4d93f083
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/korrect/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ko/korrect/package.nix

diff --git a/pkgs/by-name/ko/korrect/package.nix b/pkgs/by-name/ko/korrect/package.nix
new file mode 100644
index 000000000000..e531d4fda67d
--- /dev/null
+++ b/pkgs/by-name/ko/korrect/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchCrate,
+  rustPlatform,
+  installShellFiles,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "korrect";
+  version = "0.1.3";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-U363YI1CQg7KAUtzN2GPm4fNnD3TgJy+6hT/3JZ8e2s=";
+  };
+  cargoHash = "sha256-WP03Gv+Nai834xurVzdzV4uLA8fT/lbdu4zGWUgDKJo=";
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+      --bash <($out/bin/${finalAttrs.meta.mainProgram} completions bash) \
+      --fish <($out/bin/${finalAttrs.meta.mainProgram} completions fish) \
+      --zsh <($out/bin/${finalAttrs.meta.mainProgram} completions zsh)
+  '';
+
+  meta = {
+    description = "Kubectl version managing shim that invokes the correct kubectl version";
+    homepage = "https://gitlab.com/cromulentbanana/korrect";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dwt ];
+    mainProgram = "korrect";
+  };
+})
