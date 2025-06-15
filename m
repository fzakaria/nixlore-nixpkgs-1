From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] converged-security-suite: init at 2.8.1
Date: Sun, 15 Jun 2025 21:39:27 +0000
Message-ID: <417069.patch.6df79a104ac3@nixpkgs.nixlore.dev>
In-Reply-To: <417069@nixpkgs.nixlore.dev>
References: <417069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417069/commits/6df79a104ac310baed6f44c1d106a016e3bf7854
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../co/converged-security-suite/package.nix   | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/co/converged-security-suite/package.nix

diff --git a/pkgs/by-name/co/converged-security-suite/package.nix b/pkgs/by-name/co/converged-security-suite/package.nix
new file mode 100644
index 000000000000..3a443b5ea733
--- /dev/null
+++ b/pkgs/by-name/co/converged-security-suite/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "converged-security-suite";
+
+  version = "2.8.1";
+
+  src = fetchFromGitHub {
+    owner = "9elements";
+    repo = "converged-security-suite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/TsKKBrwiwPVyfmDvzouVRyAPLVPsLZFmIIzl0gJWL4=";
+  };
+
+  vendorHash = "sha256-p1r6LS0h5NbUdGUHEPtZydXNOjyz7jXegmbFBl38MEI=";
+
+  subPackages = [
+    "cmd/core/bg-prov"
+    "cmd/core/bg-suite"
+    "cmd/core/txt-prov"
+    "cmd/core/txt-suite"
+    "cmd/exp/amd-suite"
+    "cmd/exp/pcr0tool"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  checkPhase = ''
+    go test -v ./pkg/...
+  '';
+
+  meta = {
+    homepage = "https://github.com/9elements/converged-security-suite";
+    changelog = "https://github.com/9elements/converged-security-suite/releases/tag/v${finalAttrs.version}";
+    description = "Converged Security Suite for Intel & AMD platform security features";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      felixsinger
+    ];
+    mainProgram = "bg-prov";
+  };
+})
