From: "Ruixi-rebirth" <ruixirebirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] g-ls: init at 0.29.0
Date: Thu, 12 Dec 2024 07:23:44 +0000
Message-ID: <364499.patch.57a119fa8939@nixpkgs.nixlore.dev>
In-Reply-To: <364499@nixpkgs.nixlore.dev>
References: <364499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364499/commits/57a119fa89390d5cf915bb35d287c58d8df60d75
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/g-/g-ls/package.nix | 62 ++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/g-/g-ls/package.nix

diff --git a/pkgs/by-name/g-/g-ls/package.nix b/pkgs/by-name/g-/g-ls/package.nix
new file mode 100644
index 000000000000..1b49301f157a
--- /dev/null
+++ b/pkgs/by-name/g-/g-ls/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchurl,
+  nix-update-script,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "g-ls";
+  version = "0.29.0";
+
+  src = fetchFromGitHub {
+    owner = "Equationzhao";
+    repo = "g";
+    rev = "v${version}";
+    hash = "sha256-nQzeMlJwvGUAX53QRe4zcRx8OoTu65uHpmD2vkPkJac=";
+  };
+
+  vendorHash = "sha256-pAr/A731tzrWsCogaXD4fVSdC4kF+B2E+QXOSjHU18g=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  zshCompletion = fetchurl {
+    url = "https://raw.githubusercontent.com/Equationzhao/g/v${version}/completions/zsh/_g";
+    sha256 = "sha256-ICETDPReNIi0I3EaZWuNbj3YXRg8ihIRIAx3dVZDa/4=";
+  };
+
+  bashCompletion = fetchurl {
+    url = "https://raw.githubusercontent.com/Equationzhao/g/v${version}/completions/bash/g-completion.bash";
+    sha256 = "sha256-iVKvGKGe3X6SikbimFYttzriEHrzx2BQGXffEI48vk8=";
+  };
+
+  fishCompletion = fetchurl {
+    url = "https://raw.githubusercontent.com/Equationzhao/g/v${version}/completions/fish/g.fish";
+    sha256 = "sha256-Ub7zaT+O7v3XyVbRX6vYJ2XJkUoptfLLkHiKJZFE2A8=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --zsh ${zshCompletion}
+    installShellCompletion --bash ${bashCompletion}
+    installShellCompletion --fish ${fishCompletion}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A powerful ls alternative written in Go";
+    homepage = "https://github.com/Equationzhao/g";
+    license = lib.licenses.mit;
+    mainProgram = "g";
+    maintainers = with lib.maintainers; [ Ruixi-rebirth ];
+  };
+}
