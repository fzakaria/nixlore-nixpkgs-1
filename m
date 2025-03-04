From: "Tyler Cook" <10459406+cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goldboot: init at 0.0.10
Date: Tue, 04 Mar 2025 22:53:20 +0000
Message-ID: <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
In-Reply-To: <387127@nixpkgs.nixlore.dev>
References: <387127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387127/commits/d28aef0ba96b625f1c0aa0201f9a469b9eb43a4d
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldboot/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/go/goldboot/package.nix

diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
new file mode 100644
index 000000000000..badc531c25c1
--- /dev/null
+++ b/pkgs/by-name/go/goldboot/package.nix
@@ -0,0 +1,57 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+  versionCheckHook,
+  pkg-config,
+  zstd,
+  OVMF,
+  qemu,
+  qemu-utils,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "goldboot";
+  version = "0.0.10";
+
+  src = fetchFromGitHub {
+    owner = "fossable";
+    repo = "goldboot";
+    rev = "goldboot-v${finalAttrs.version}";
+    hash = "sha256-O9yhyJZpjQxC0HP43RsOgPMOKp6d23SNhMLiGtmwXzs=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-NF0Fj+r6qWcM4VEIm1fzveZuz6MIaG32Z+zBfSMC/t4=";
+
+  buildAndTestSubdir = "goldboot";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    zstd
+    OVMF
+    qemu
+    qemu-utils
+    openssl
+  ];
+
+  # Tests require networking, so skip them for now
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "goldboot";
+    description = "Immutable infrastructure for the desktop";
+    homepage = "https://github.com/fossable/goldboot";
+    changelog = "https://github.com/fossable/goldboot/releases/tag/goldboot-v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ cilki ];
+  };
+})
