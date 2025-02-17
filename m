From: "Lorenzo Bevilacqua" <43483037+ardubev16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kube-review: init at 0.4.0
Date: Mon, 17 Feb 2025 01:42:07 +0000
Message-ID: <382713.patch.ebd23f3d766f@nixpkgs.nixlore.dev>
In-Reply-To: <382713@nixpkgs.nixlore.dev>
References: <382713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382713/commits/ebd23f3d766fa867efef5f5e448cc89ee4f75142
X-GitHub-Login: ardubev16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-review/package.nix | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ku/kube-review/package.nix

diff --git a/pkgs/by-name/ku/kube-review/package.nix b/pkgs/by-name/ku/kube-review/package.nix
new file mode 100644
index 000000000000..d79fe86c261f
--- /dev/null
+++ b/pkgs/by-name/ku/kube-review/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "kube-review";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "anderseknert";
+    repo = "kube-review";
+    tag = "v${version}";
+    hash = "sha256-0wDapaV1e6QNZWeHG86t12iu1yW1LW6mnpdWIrwvBFk=";
+  };
+
+  vendorHash = "sha256-lzhjIX+67S+68erlJNHVXMKgRFUUyG+ymZEKVKRRpRc=";
+  ldflags = [
+    "-X github.com/anderseknert/kube-review/cmd.version=v${version}"
+  ];
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Create Kubernetes AdmissionReview requests from Kubernetes resource manifests";
+    mainProgram = "kube-review";
+    homepage = "https://github.com/anderseknert/kube-review";
+    changelog = "https://github.com/anderseknert/kube-review/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.ardubev16 ];
+  };
+}
