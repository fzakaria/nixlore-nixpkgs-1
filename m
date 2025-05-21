From: "Yury Shvedov" <yury.shvedov@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxydetox: init at 0.12.0
Date: Wed, 21 May 2025 16:45:08 +0000
Message-ID: <409479.patch.339dee5d8bc5@nixpkgs.nixlore.dev>
In-Reply-To: <409479@nixpkgs.nixlore.dev>
References: <409479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409479/commits/339dee5d8bc5962ad4a27a73a8dd3c1ad63afbb4
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A http proxy which can evaluate PAC files and forward to the correct
parent proxy with authentication

Change-Id: If04bf68d0bdcf9827a376a5c96d48ec99284e108
---
 pkgs/by-name/pr/proxydetox/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pr/proxydetox/package.nix

diff --git a/pkgs/by-name/pr/proxydetox/package.nix b/pkgs/by-name/pr/proxydetox/package.nix
new file mode 100644
index 000000000000..4e8b2e65412e
--- /dev/null
+++ b/pkgs/by-name/pr/proxydetox/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  krb5,
+
+  with-negotiate ? true,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "proxydetox";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "kiron1";
+    repo = "proxydetox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zC3ThkNStF1vdpXfHmnb/Hq3+kYig5Snt4APKhgkUyE=";
+  };
+  cargoHash = "sha256-7p7gpeeRt7X54A15RrNv91PBjuSDulX+7YHCT9uS0lk=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    krb5
+  ];
+
+  buildFeatures = lib.optional with-negotiate "negotiate";
+
+  # To build libgssapi-sys
+  env.LD_LIBRARY_PATH = lib.makeLibraryPath finalAttrs.buildInputs;
+
+  meta = {
+    description = "Http proxy with atomatic configuration and authentication";
+    longDescription = ''
+      A http proxy which can evaluate PAC files and forward to the correct
+      parent proxy with authentication.
+    '';
+    homepage = "https://proxydetox.colorto.cc/";
+    downloadPage = "https://github.com/kiron1/proxydetox/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/kiron1/proxydetox/commits/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux; # TODO: This could be used under darwin
+    maintainers = with lib.maintainers; [ shved ];
+    mainProgram = "proxydetox";
+  };
+})
