From: "tobifroe" <froeltob@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] klog-rs: init at 0.0.3
Date: Wed, 02 Oct 2024 06:21:20 +0000
Message-ID: <345863.patch.da26ed26f00f@nixpkgs.nixlore.dev>
In-Reply-To: <345863@nixpkgs.nixlore.dev>
References: <345863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345863/commits/da26ed26f00f6b7525b21a20ece706b34acb4427
X-GitHub-Login: tobifroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klog-rs/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/kl/klog-rs/package.nix

diff --git a/pkgs/by-name/kl/klog-rs/package.nix b/pkgs/by-name/kl/klog-rs/package.nix
new file mode 100644
index 000000000000..110c4a111a77
--- /dev/null
+++ b/pkgs/by-name/kl/klog-rs/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "klog-rs";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "tobifroe";
+    repo = "klog";
+    rev = version;
+    hash = "sha256-HEGxg277483ZZpXKFIBTAITKie/iBfbz9KmtqzlGC3E=";
+  };
+  cargoHash = "sha256-mOFzlq5AEks9vwjk2FxTGLyw6RkI44kml2t8r1UsdOk=";
+  checkFlags = [
+    # this integration test depends on a running kubernetes cluster
+    "--skip=k8s::tests::test_get_pod_list"
+  ];
+
+  meta = {
+    description = "Tool to tail logs of multiple Kubernetes pods simultaneously";
+    homepage = "https://github.com/tobifroe/klog";
+    changelog = "https://github.com/tobifroe/klog/releases/tag/${version}";
+    license = lib.licenses.mit;
+    mainProgram = "klog";
+    maintainers = with lib.maintainers; [ tobifroe ];
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
