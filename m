From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gogup: init at 0.27.3
Date: Tue, 06 Aug 2024 17:10:39 +0000
Message-ID: <332765.patch.0f7ac94326b3@nixpkgs.nixlore.dev>
In-Reply-To: <332765@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765/commits/0f7ac94326b3560368809dc56bdedde6ac0c5d63
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/go/gogup/package.nix | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/go/gogup/package.nix

diff --git a/pkgs/by-name/go/gogup/package.nix b/pkgs/by-name/go/gogup/package.nix
new file mode 100644
index 000000000000..269a9a1a399a
--- /dev/null
+++ b/pkgs/by-name/go/gogup/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gogup";
+  version = "0.27.3";
+
+  src = fetchFromGitHub {
+    owner = "nao1215";
+    repo = "gup";
+    rev = "v${version}";
+    hash = "sha256-8DtD22kvGez2iX0VqoZ1zSydcNYnDz3r698nXEwtoZE=";
+  };
+
+  vendorHash = "sha256-yqCmo33ihkaPK8iL5cnCIGbOLkdXjuIWLwtgAa+KB8Y=";
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-X github.com/nao1215/gup/internal/cmdinfo.Version=v${version}"
+  ];
+
+  meta = with lib; {
+    description = "Update binaries installed by 'go install' with goroutines";
+    changelog = "https://github.com/nao1215/gup/blob/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/nao1215/gup";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ phanirithvij ];
+    mainProgram = "gup";
+  };
+}
