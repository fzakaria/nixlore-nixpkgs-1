From: "Sebastian Wendel" <nixpkgs.aiX5ph@srx.digital>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-github-exporter: init at 1.1.0
Date: Mon, 22 Apr 2024 12:57:15 +0000
Message-ID: <305997.patch.bfb984b2f108@nixpkgs.nixlore.dev>
In-Reply-To: <305997@nixpkgs.nixlore.dev>
References: <305997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305997/commits/bfb984b2f1082bd5111dde28d6877accf8bf5361
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-github-exporter/package.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-github-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-github-exporter/package.nix b/pkgs/by-name/pr/prometheus-github-exporter/package.nix
new file mode 100644
index 000000000000..a06079590442
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-github-exporter/package.nix
@@ -0,0 +1,22 @@
+{ lib, buildGoModule, fetchFromGitHub, }:
+buildGoModule rec {
+  pname = "prometheus-github-exporter";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "githubexporter";
+    repo = "github-exporter";
+    rev = "${version}";
+    hash = "sha256-sHmugAVi9wGh0sR6tPDXp0FlRG96WY4/MXMHv2TC50E=";
+  };
+
+  vendorHash = "sha256-ZO9Dq9tuNP+262eEwBzptBMNtGIxkc7y4MCwMnRSTnE=";
+
+  meta = with lib; {
+    homepage = "https://github.com/githubexporter/github-exporter";
+    description = "Github Exporter for Prometheus";
+    license = licenses.mit;
+    mainProgram = "github-exporter";
+    maintainers = with maintainers; [ swendel ];
+  };
+}
