From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfga: init at 1.5.0
Date: Mon, 11 Mar 2024 15:52:12 +0000
Message-ID: <295024.patch.888bfb2eb4a5@nixpkgs.nixlore.dev>
In-Reply-To: <295024@nixpkgs.nixlore.dev>
References: <295024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295024/commits/888bfb2eb4a5330275cc97954c2816c04e808a79
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfga/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/op/openfga/package.nix

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
new file mode 100644
index 000000000000..43e364ad7809
--- /dev/null
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "openfga";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "openfga";
+    repo = "openfga";
+    rev = "v${version}";
+    hash = "sha256-lqAoIOnizfvZm/NjGeinXzoci+ykmzdFtLDGeNoi97c=";
+  };
+
+  vendorHash = "sha256-vUfyo7/mapAzNs6RV+GVj5gOPEpMypNNIkoUgnBYTjA=";
+
+  subPackages = [ "cmd/openfga" ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/openfga/openfga/internal/build.Version=v${version}"
+    "-X github.com/openfga/openfga/internal/build.Commit=${src.rev}"
+    "-X github.com/openfga/openfga/internal/build.Date=1970-01-01-00:00:01"
+    "-X github.com/openfga/openfga/internal/build.ProjectName=openfga"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd openfga \
+      --bash <($out/bin/openfga completion bash) \
+      --zsh <($out/bin/openfga completion zsh) \
+      --fish <($out/bin/openfga completion fish)
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/openfga/openfga";
+    description = "A high-performance and flexible authorization/permission engine built for developers and inspired by Google Zanzibar";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lucperkins ];
+    platforms = platforms.all;
+    mainProgram = "openfga";
+  };
+}
