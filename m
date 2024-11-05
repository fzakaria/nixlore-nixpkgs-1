From: "Mathieu St-Louis" <matfino+gh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] testkube: init at 2.1.56
Date: Tue, 05 Nov 2024 03:21:01 +0000
Message-ID: <353751.patch.ddb6b26b47d6@nixpkgs.nixlore.dev>
In-Reply-To: <353751@nixpkgs.nixlore.dev>
References: <353751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353751/commits/ddb6b26b47d6f699a1e4631253f7d713a73b0f86
X-GitHub-Login: mathstlouis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testkube/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/te/testkube/package.nix

diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
new file mode 100644
index 000000000000..4f4e411f5537
--- /dev/null
+++ b/pkgs/by-name/te/testkube/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "testkube";
+  version = "2.1.56";
+
+  src = fetchFromGitHub {
+    owner = "kubeshop";
+    repo = "testkube";
+    rev = "v${version}";
+    sha256 = "sha256-P+A9lUMzQ3M0SEVZBMDSMj8S0uCsEhadv5vDRxbQORA=";
+  };
+
+  vendorHash = "sha256-44aIwddMH6CMfTno90xGkHgna4DO2Ii3KhpMwv6Zjmo=";
+
+  ldflags = [
+    "-X main.version=${version}"
+    "-X main.builtBy=nixpkgs"
+    "-X main.commit=v${version}"
+    "-X main.date=1970-01-01-00:00:01"
+  ];
+
+  doCheck = false;
+  subPackages = [ "cmd/kubectl-testkube" ];
+
+  meta = with lib; {
+    description = "Kubernetes-native framework for test definition and execution";
+    homepage = "https://github.com/kubeshop/testkube/";
+    license = licenses.mit;
+    mainProgram = "kubectl-testkube";
+    maintainers = with maintainers; [ ];
+  };
+}
