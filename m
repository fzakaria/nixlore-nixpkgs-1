From: "Yuchen He" <yuchenhe126@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] explo: init at 0.11.0
Date: Mon, 30 Jun 2025 17:24:40 +0000
Message-ID: <421299.patch.3b2c3e65b32b@nixpkgs.nixlore.dev>
In-Reply-To: <421299@nixpkgs.nixlore.dev>
References: <421299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421299/commits/3b2c3e65b32b394ff663764c577cd42ebbddd457
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yuchen He <yuchenhe126@gmail.com>
---
 pkgs/by-name/ex/explo/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ex/explo/package.nix

diff --git a/pkgs/by-name/ex/explo/package.nix b/pkgs/by-name/ex/explo/package.nix
new file mode 100644
index 000000000000..30aafb9813d3
--- /dev/null
+++ b/pkgs/by-name/ex/explo/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "explo";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "LumePart";
+    repo = "Explo";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-uBJe6bSStVIoKw9Aa/vtojlMOxo7c7RzfJTlZyRdvEk=";
+  };
+
+  vendorHash = "sha256-Npi6rwopOADlbbi0RdalfRtiH2tdgXWWrIhYcYKSRZg=";
+
+  postInstall = ''
+    mv $out/bin/main $out/bin/explo
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Spotify's \"Discover Weekly\" for self-hosted music systems";
+    homepage = "https://github.com/LumePart/Explo/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lilacious ];
+    mainProgram = "explo";
+  };
+})
