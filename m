From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdtsql: init at 0.1.0
Date: Sat, 01 Mar 2025 15:50:52 +0000
Message-ID: <386127.patch.c8fab731982e@nixpkgs.nixlore.dev>
In-Reply-To: <386127@nixpkgs.nixlore.dev>
References: <386127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386127/commits/c8fab731982eb9307be138766d2b7c0bc85da2f7
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdtsql/package.nix | 49 ++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/md/mdtsql/package.nix

diff --git a/pkgs/by-name/md/mdtsql/package.nix b/pkgs/by-name/md/mdtsql/package.nix
new file mode 100644
index 000000000000..69c3935d2934
--- /dev/null
+++ b/pkgs/by-name/md/mdtsql/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  buildPackages,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "mdtsql";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "noborus";
+    repo = "mdtsql";
+    tag = "v${version}";
+    hash = "sha256-D9suWLrVQOztz0rRjEo+pjxQlGWOOsk3EUbkN9yuriY=";
+  };
+
+  vendorHash = "sha256-psXnLMhrApyBjDY/S4WwIM1GLczyn4dUmX2fWSTq7mQ=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd mdtsql \
+        --bash <(${emulator} $out/bin/mdtsql completion bash) \
+        --fish <(${emulator} $out/bin/mdtsql completion fish) \
+        --zsh <(${emulator} $out/bin/mdtsql completion zsh)
+    ''
+  );
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Execute SQL to markdown table and convert to other format";
+    homepage = "https://github.com/noborus/mdtsql";
+    changelog = "https://github.com/noborus/mdtsql/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "mdtsql";
+  };
+}
