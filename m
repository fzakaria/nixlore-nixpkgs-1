From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gowall: init at 0.1.5
Date: Mon, 05 Aug 2024 06:06:11 +0000
Message-ID: <332409.patch.de378c8df827@nixpkgs.nixlore.dev>
In-Reply-To: <332409@nixpkgs.nixlore.dev>
References: <332409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332409/commits/de378c8df8276d7da4c5ae9427451f904cf542e3
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gowall/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/go/gowall/package.nix

diff --git a/pkgs/by-name/go/gowall/package.nix b/pkgs/by-name/go/gowall/package.nix
new file mode 100644
index 000000000000..d15d388c24a2
--- /dev/null
+++ b/pkgs/by-name/go/gowall/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "gowall";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "Achno";
+    repo = "gowall";
+    rev = "v${version}";
+    hash = "sha256-4h7vRu1aqCGccKx2UiLSFNloqf22QUml4BHkKzzdwYA=";
+  };
+
+  vendorHash = "sha256-jNx4ehew+IBx7M6ey/rT0vb53+9OBVYSEDJv8JWfZIw=";
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd gowall \
+      --bash <($out/bin/gowall completion bash) \
+      --fish <($out/bin/gowall completion fish) \
+      --zsh <($out/bin/gowall completion zsh)
+  '';
+
+  meta = {
+    changelog = "https://github.com/Achno/gowall/releases/tag/v${version}";
+    description = "Tool to convert a Wallpaper's color scheme / palette";
+    homepage = "https://github.com/Achno/gowall";
+    license = lib.licenses.mit;
+    mainProgram = "gowall";
+    maintainers = with lib.maintainers; [
+      crem
+      emilytrau
+    ];
+  };
+}
