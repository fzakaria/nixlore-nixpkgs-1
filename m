From: "PandaNZ" <phil.mander.nz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aws-signing-helper: init at 1.3.0
Date: Wed, 04 Dec 2024 23:27:12 +0000
Message-ID: <361907.patch.6dfbe8d4e1bc@nixpkgs.nixlore.dev>
In-Reply-To: <361907@nixpkgs.nixlore.dev>
References: <361907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361907/commits/6dfbe8d4e1bcc67e1fae572ced1833eef0da7712
X-GitHub-Login: pandanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/aw/aws-signing-helper/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-signing-helper/package.nix

diff --git a/pkgs/by-name/aw/aws-signing-helper/package.nix b/pkgs/by-name/aw/aws-signing-helper/package.nix
new file mode 100644
index 000000000000..9b84191ed9d5
--- /dev/null
+++ b/pkgs/by-name/aw/aws-signing-helper/package.nix
@@ -0,0 +1,40 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  bash,
+}:
+buildGoModule rec {
+  pname = "aws-signing-helper";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "rolesanywhere-credential-helper";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vY8ZJnNV5xt8qxp2sCLYoavcggjS/+LHJysREtCgCJE=";
+  };
+  vendorHash = "sha256-QKKgBIocJoGbfs78PxNBLBi4KTDPtSuhzvsb6OBhNWQ=";
+
+  checkPhase = ''
+    runHook preCheck
+    export SHELL=${bash}/bin/bash
+    go test ./cmd/...
+    runHook postCheck
+  '';
+
+  nativeBuildInputs = [ bash ];
+
+  postInstall = ''
+    mv $out/bin/rolesanywhere-credential-helper $out/bin/aws_signing_helper
+  '';
+
+  meta = {
+    description = "AWS Signing Helper for IAM Roles Anywhere";
+    homepage = "https://github.com/aws/rolesanywhere-credential-helper";
+    changelog = "https://github.com/aws/rolesanywhere-credential-helper/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    mainProgram = "aws_signing_helper";
+    maintainers = with lib.maintainers; [ pandanz ];
+  };
+}
