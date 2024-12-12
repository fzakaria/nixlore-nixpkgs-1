From: "Ruixi-rebirth" <ruixirebirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] g-ls: init at 0.30.0
Date: Thu, 12 Dec 2024 08:01:09 +0000
Message-ID: <364505.patch.4e324117dd3f@nixpkgs.nixlore.dev>
In-Reply-To: <364505@nixpkgs.nixlore.dev>
References: <364505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364505/commits/4e324117dd3f706d6b284fcb3b340fd44a3d6336
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/g-/g-ls/package.nix | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/g-/g-ls/package.nix

diff --git a/pkgs/by-name/g-/g-ls/package.nix b/pkgs/by-name/g-/g-ls/package.nix
new file mode 100644
index 000000000000..bea5ed3e1b43
--- /dev/null
+++ b/pkgs/by-name/g-/g-ls/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "g-ls";
+  version = "0.30.0";
+
+  src = fetchFromGitHub {
+    owner = "Equationzhao";
+    repo = "g";
+    tag = "v${version}";
+    hash = "sha256-OaYWorybwUxG452b0vEKwryxmRaNTQ5xDWe9GmEWuGE=";
+  };
+
+  vendorHash = "sha256-E/4iB1apLCOEtijCZymObz0Zjlf0+dQC37ALSbl1tr0=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion \
+      --bash completions/bash/g-completion.bash \
+      --zsh completions/zsh/_g \
+      --fish completions/fish/g.fish
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Powerful ls alternative written in Go";
+    homepage = "https://github.com/Equationzhao/g";
+    changelog = "https://github.com/Equationzhao/g/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "g";
+    maintainers = with lib.maintainers; [ Ruixi-rebirth ];
+  };
+}
