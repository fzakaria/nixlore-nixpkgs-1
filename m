From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubectl-df-pv: init at 0.3.0
Date: Wed, 17 Jul 2024 22:12:16 +0000
Message-ID: <328036.patch.946e9f21604d@nixpkgs.nixlore.dev>
In-Reply-To: <328036@nixpkgs.nixlore.dev>
References: <328036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328036/commits/946e9f21604d7845019190d2c4c50761d1662fcc
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-df-pv/package.nix | 27 +++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-df-pv/package.nix

diff --git a/pkgs/by-name/ku/kubectl-df-pv/package.nix b/pkgs/by-name/ku/kubectl-df-pv/package.nix
new file mode 100644
index 000000000000..6a55bd489ac4
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-df-pv/package.nix
@@ -0,0 +1,27 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+
+buildGoModule rec {
+  pname = "kubectl-df-pv";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "yashbhutwala";
+    repo = "kubectl-df-pv";
+    rev = "v${version}";
+    hash = "sha256-FxKqkxLMNfCXuahKTMod6kWKZ/ucYeIEFcS8BmpbLWg=";
+  };
+
+  vendorHash = "sha256-YkDPgN7jBvYveiyU8N+3Ia52SEmlzC0TGBQjUuIAaw0=";
+
+  meta = {
+    description = "df (disk free)-like utility for persistent volumes on kubernetes";
+    mainProgram = "df-pv";
+    homepage = "https://github.com/yashbhutwala/kubectl-df-pv";
+    changelog = "https://github.com/yashbhutwala/kubectl-df-pv/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jemand771  ];
+  };
+}
