From: "Andrew Field" <27866671+andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iw4x-launcher: init at 0.10.10
Date: Wed, 25 Jun 2025 11:19:58 +0000
Message-ID: <419845.patch.89e05d6c71d0@nixpkgs.nixlore.dev>
In-Reply-To: <419845@nixpkgs.nixlore.dev>
References: <419845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419845/commits/89e05d6c71d0a9450230ca117e2be4a62228146b
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iw4x-launcher/package.nix | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/iw/iw4x-launcher/package.nix

diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
new file mode 100644
index 000000000000..6c3cc6eb5c10
--- /dev/null
+++ b/pkgs/by-name/iw/iw4x-launcher/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "iw4x-launcher";
+  version = "0.10.10";
+
+  src = fetchFromGitHub {
+    owner = "iw4x";
+    repo = "launcher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VJxOkgk96DnmnlBh5jDFjKVDv7eMtx8RHg7qn0gQpaU=";
+  };
+
+  cargoHash = "sha256-nAqT4lkn9H9Yh87Ud+GtRAwgoFbAZNhJtWq2GgrcFbk=";
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ pkg-config ];
+
+  env.OPENSSL_NO_VENDOR = true;
+
+  meta = {
+    description = "Official launcher for the IW4x mod";
+    longDescription = "IW4x allows you to relive Call of Duty: Modern Warfare 2 (2009) in a secure environment with expanded modding capabilites";
+    homepage = "https://iw4x.dev";
+    downloadPage = "https://github.com/iw4x/launcher";
+    changelog = "https://github.com/iw4x/launcher/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ andrewfield ];
+    mainProgram = "iw4x-launcher";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
