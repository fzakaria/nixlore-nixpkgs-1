From: "kpcyrd" <git@rxv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sh4d0wup: init at 0.11.0
Date: Wed, 02 Apr 2025 09:30:36 +0000
Message-ID: <395433.patch.68f90f4481c4@nixpkgs.nixlore.dev>
In-Reply-To: <395433@nixpkgs.nixlore.dev>
References: <395433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395433/commits/68f90f4481c480681e7a0858893c3bf8cb39d2db
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sh4d0wup/package.nix | 77 ++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/sh/sh4d0wup/package.nix

diff --git a/pkgs/by-name/sh/sh4d0wup/package.nix b/pkgs/by-name/sh/sh4d0wup/package.nix
new file mode 100644
index 000000000000..93ef3f73bd6e
--- /dev/null
+++ b/pkgs/by-name/sh/sh4d0wup/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromGitHub,
+  gcc,
+  go,
+  makeWrapper,
+  nix-update-script,
+  openssl,
+  pcsclite,
+  pkg-config,
+  podman,
+  rustPlatform,
+  rustc,
+  sequoia-sq,
+  shared-mime-info,
+  versionCheckHook,
+  xz, # for liblzma
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sh4d0wup";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "kpcyrd";
+    repo = "sh4d0wup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gzkh+JYwuYvdNljB6agEVd7WxqJ5lI3sseY3BlkLmXs=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-FjRlKlOX78QClzhhFhkZuaOLA6XpFziSghJltlRPt20=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+  buildInputs = [
+    openssl
+    pcsclite
+    xz
+    zstd
+  ];
+  postInstall = ''
+    wrapProgram $out/bin/sh4d0wup \
+      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
+  '';
+
+  checkInputs = [ sequoia-sq ];
+  preCheck = ''
+    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${shared-mime-info}/share
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  passthru.updateScript = nix-update-script { };
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+    SH4D0WUP_GCC_BINARY = lib.getExe gcc;
+    SH4D0WUP_GO_BINARY = lib.getExe go;
+    SH4D0WUP_PODMAN_BINARY = lib.getExe podman;
+    SH4D0WUP_RUSTC_BINARY = lib.getExe' rustc "rustc";
+    SH4D0WUP_SQ_BINARY = lib.getExe sequoia-sq;
+  };
+
+  meta = {
+    description = "Signing-key abuse and update exploitation framework";
+    homepage = "https://github.com/kpcyrd/sh4d0wup";
+    changelog = "https://github.com/kpcyrd/sh4d0wup/releases/tag/v${finalAttrs.version}";
+    mainProgram = "sh4d0wup";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ kpcyrd ];
+    platforms = lib.platforms.all;
+  };
+})
