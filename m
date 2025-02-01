From: "nayeko" <nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readest: init at 0.9.19
Date: Sat, 01 Feb 2025 18:25:32 +0000
Message-ID: <378599.patch.62b0d3108523@nixpkgs.nixlore.dev>
In-Reply-To: <378599@nixpkgs.nixlore.dev>
References: <378599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378599/commits/62b0d310852311d388714711abe6ebc1efcde1fe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readest/package.nix | 104 ++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/re/readest/package.nix

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
new file mode 100644
index 000000000000..0bc63d1fab9e
--- /dev/null
+++ b/pkgs/by-name/re/readest/package.nix
@@ -0,0 +1,104 @@
+{
+  rustPlatform,
+  pnpm_9,
+  cargo-tauri,
+  nodejs,
+  pkg-config,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  fetchFromGitHub,
+  gtk3,
+  librsvg,
+  openssl,
+  autoPatchelfHook,
+  lib,
+  nix-update-script,
+  moreutils,
+  jq,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "readest";
+  version = "0.9.19";
+
+  src = fetchFromGitHub {
+    owner = "readest";
+    repo = "readest";
+    tag = "v${version}";
+    hash = "sha256-Z84vH6vEtUMly++I+2AWBGl+3NXEAyjSIVJ57DnUS54=";
+    fetchSubmodules = true;
+  };
+
+  postUnpack = ''
+    # pnpm.configHook has to write to ../.., as our sourceRoot is set to apps/readest-app
+    chmod -R +w .
+  '';
+
+  sourceRoot = "${src.name}/apps/readest-app";
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit pname version src;
+    hash = "sha256-gHYZpUQOznFIwH0w0tyWyQYyOwNwL8aRcDthx902h+4=";
+  };
+
+  pnpmRoot = "../..";
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-uAVYvyNKK0megsl3QEfN3vbuO1gJfwbOm9K0SohuGfg=";
+
+  cargoRoot = "../..";
+
+  buildAndTestSubdir = "src-tauri";
+
+  postPatch = ''
+    substituteInPlace src-tauri/Cargo.toml \
+      --replace-fail '"devtools"' '"devtools", "rustls-tls"'
+    substituteInPlace src-tauri/tauri.conf.json \
+      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false' \
+      --replace-fail '"Readest"' '"readest"'
+    jq 'del(.plugins."deep-link")' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
+    substituteInPlace src/services/constants.ts \
+      --replace-fail "autoCheckUpdates: true" "autoCheckUpdates: false"
+  '';
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    pnpm_9.configHook
+    pkg-config
+    wrapGAppsHook3
+    autoPatchelfHook
+    moreutils
+    jq
+  ];
+
+  buildInputs = [
+    webkitgtk_4_1
+    gtk3
+    librsvg
+    openssl
+  ];
+
+  preBuild = ''
+    pnpm setup-pdfjs
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern, feature-rich ebook reader";
+    homepage = "https://github.com/readest/readest";
+    changelog = "https://github.com/readest/readest/releases/tag/v${version}";
+    mainProgram = "readest";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ nayeko ];
+    platforms = lib.platforms.linux;
+  };
+}
