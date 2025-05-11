From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-psp: init at 0.2.8
Date: Sun, 11 May 2025 09:57:12 +0000
Message-ID: <406129.patch.574ceced4a31@nixpkgs.nixlore.dev>
In-Reply-To: <406129@nixpkgs.nixlore.dev>
References: <406129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406129/commits/574ceced4a31e2d5ac71fea1c6c55a0283f45ee8
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-psp/package.nix | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-psp/package.nix

diff --git a/pkgs/by-name/ca/cargo-psp/package.nix b/pkgs/by-name/ca/cargo-psp/package.nix
new file mode 100644
index 000000000000..03957e7599a3
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-psp/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+  makeBinaryWrapper,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-psp";
+  version = "0.2.8";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Jud89nYJq4xZn2HudmSA82hOYwItrrTblhIfeqqIqm8=";
+  };
+
+  cargoHash = "sha256-oL2KbhpqvPhtN7hpAuR6a383pPKlW1XuXkoew0ZvPUo=";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/cargo-psp" \
+      --prefix PATH : "$out/bin"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cargo build wrapper for creating Sony PSP executables";
+    homepage = "https://github.com/overdrivenpotato/rust-psp/tree/master/cargo-psp";
+    changelog = "https://github.com/overdrivenpotato/rust-psp/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "cargo-psp";
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [
+      griffi-gh
+    ];
+  };
+})
