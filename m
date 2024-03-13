From: "Hacky-The-Sheep" <jon.nguyen7@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added gonamer package
Date: Wed, 13 Mar 2024 04:36:54 +0000
Message-ID: <295515.patch.d4d9d2a6f1c2@nixpkgs.nixlore.dev>
In-Reply-To: <295515@nixpkgs.nixlore.dev>
References: <295515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295515/commits/d4d9d2a6f1c27976a226d20ddc7bebab76959f68
X-GitHub-Login: Hacky-The-Sheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gonamer/default.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/go/gonamer/default.nix

diff --git a/pkgs/by-name/go/gonamer/default.nix b/pkgs/by-name/go/gonamer/default.nix
new file mode 100644
index 000000000000..3fa6744478f4
--- /dev/null
+++ b/pkgs/by-name/go/gonamer/default.nix
@@ -0,0 +1,40 @@
+{ lib, buildGoModule, installShellFiles, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "gonamer";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Hacky-The-Sheep";
+    repo = "gonamer";
+    rev = "v${version}";
+    hash = lib.fakeHash;
+  };
+
+  vendorHash = lib.fakeHash;
+
+  GOWORK = "off";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
+
+  postInstall = ''
+    $out/bin/gonamer man > pop.1
+    installManPage gonamer.1
+    installShellCompletion --cmd gonamer \
+      --bash <($out/bin/gonamer completion bash) \
+      --fish <($out/bin/gonamer completion fish) \
+      --zsh <($out/bin/gonamer completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "A Media Renaming Tool";
+    homepage = "https://github.com/Hacky-The-Sheep/gonamer";
+    changelog = "https://github.com/Hacky-The-Sheep/gonamer/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Hacky-The-Sheep ];
+  };
+}
