From: "Matic Rupnik" <m@r.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] v1
Date: Sun, 23 Mar 2025 17:59:47 +0000
Message-ID: <392467.patch.3508e38cbdf4@nixpkgs.nixlore.dev>
In-Reply-To: <392467@nixpkgs.nixlore.dev>
References: <392467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392467/commits/3508e38cbdf4dba02ebf6e98d12a6b9956bbc550
X-GitHub-Login: mrupnikm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm-sops/default.nix  | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/helm-sops/default.nix

diff --git a/pkgs/applications/networking/cluster/helm-sops/default.nix b/pkgs/applications/networking/cluster/helm-sops/default.nix
new file mode 100644
index 000000000000..468f5f0c27a1
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm-sops/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, buildGoModule, fetchFromGitHub, helm, sops }:
+
+buildGoModule rec {
+  pname = "helm-sops";
+  version = "20250205-1";  # Replace with the correct version
+
+  src = fetchFromGitHub {
+    owner = "camptocamp";  # Replace with the correct owner
+    repo = "helm-sops";
+    rev = "20250205-1";
+    sha256 = "sha256-xkHv+PM2acwk9uwAHlVgBbJKhofAU60KJykMEx7Zq8I=";  # Replace with the correct sha256 hash
+  };
+
+  vendorHash = "sha256-jynNpi9XRaLLW1rbvFTgX5CHDoJxagFpx9nGK0F2H0Y=";
+
+  nativeBuildInputs = [ helm sops ];
+
+  meta = with lib; {
+    description = "A Helm plugin to encrypt secrets with SOPS";
+    homepage = "https://github.com/camptocamp/helm-sops";  # Replace with the correct homepage URL
+    license = licenses.gpl3Only;  # Replace with the correct license
+    maintainers = with maintainers; [ mrupnikm ];  # Replace with your GitHub username
+  };
+}
