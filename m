From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idmail: init at 1.0.1
Date: Mon, 17 Feb 2025 20:49:16 +0000
Message-ID: <382928.patch.2484fd54d1df@nixpkgs.nixlore.dev>
In-Reply-To: <382928@nixpkgs.nixlore.dev>
References: <382928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382928/commits/2484fd54d1df17497efddb4e96e0c2cfc3619032
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idmail/package.nix | 81 ++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/id/idmail/package.nix

diff --git a/pkgs/by-name/id/idmail/package.nix b/pkgs/by-name/id/idmail/package.nix
new file mode 100644
index 000000000000..039ce22b3ccc
--- /dev/null
+++ b/pkgs/by-name/id/idmail/package.nix
@@ -0,0 +1,81 @@
+{
+  binaryen,
+  cargo-leptos,
+  fetchFromGitHub,
+  lib,
+  rustc,
+  makeWrapper,
+  nix-update-script,
+  nodePackages,
+  rustPlatform,
+  tailwindcss_3,
+  wasm-bindgen-cli_0_2_100,
+}:
+let
+  tailwindcss = tailwindcss_3.overrideAttrs (_prev: {
+    plugins = [
+      nodePackages."@tailwindcss/aspect-ratio"
+      nodePackages."@tailwindcss/forms"
+      nodePackages."@tailwindcss/line-clamp"
+      nodePackages."@tailwindcss/typography"
+    ];
+  });
+in
+rustPlatform.buildRustPackage rec {
+  pname = "idmail";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "oddlama";
+    repo = "idmail";
+    tag = "v${version}";
+    hash = "sha256-9rl2UG8DeWd8hVh3N+dqyV5gO0LErok+kZ1vQZnVAe8=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-UcS2gAoa2fzPu6hh8I5sXSHHbAmzsecT44Ju2CVsK0Q=";
+
+  RUSTC_BOOTSTRAP = 1;
+  RUSTFLAGS = "--cfg=web_sys_unstable_apis";
+
+  nativeBuildInputs = [
+    wasm-bindgen-cli_0_2_100
+    binaryen
+    cargo-leptos
+    rustc.llvmPackages.lld
+    tailwindcss
+    makeWrapper
+  ];
+  buildPhase = ''
+    runHook preBuild
+
+    cargo leptos build --release
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share
+    cp target/release/idmail $out/bin
+    cp -r target/site $out/share
+    wrapProgram $out/bin/idmail --set LEPTOS_SITE_ROOT $out/share/site
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Email alias and account management interface for self-hosted mailservers";
+    homepage = "https://github.com/oddlama/idmail";
+    changelog = "https://github.com/oddlama/idmail/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      oddlama
+      patrickdag
+    ];
+    mainProgram = "idmail";
+  };
+}
