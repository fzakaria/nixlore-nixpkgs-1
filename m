From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-track: init at 0.2.0
Date: Sun, 23 Mar 2025 21:41:39 +0000
Message-ID: <392522.patch.20bf88623263@nixpkgs.nixlore.dev>
In-Reply-To: <392522@nixpkgs.nixlore.dev>
References: <392522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392522/commits/20bf8862326316def616437fd532833dcb2acbb5
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpkgs-track/package.nix | 44 +++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixpkgs-track/package.nix

diff --git a/pkgs/by-name/ni/nixpkgs-track/package.nix b/pkgs/by-name/ni/nixpkgs-track/package.nix
new file mode 100644
index 000000000000..4994f776d6c6
--- /dev/null
+++ b/pkgs/by-name/ni/nixpkgs-track/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nixpkgs-track";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "uncenter";
+    repo = "nixpkgs-track";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iJqYn+MttFBmcAI2HKALAAYayFzvdAtkmNwM+IewxRM=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-jC3E8BPuzRCI+smuqeWzNDA9MOcK/PDzZZPnvBVqSXI=";
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [
+    pkg-config
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Track where Nixpkgs pull requests have reached";
+    homepage = "https://github.com/uncenter/nixpkgs-track";
+    license = lib.licenses.mit;
+    mainProgram = "nixpkgs-track";
+    maintainers = with lib.maintainers; [
+      isabelroses
+      uncenter
+    ];
+  };
+})
