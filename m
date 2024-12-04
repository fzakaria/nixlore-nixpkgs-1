From: "PandaNZ" <phil.mander.nz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adding aws-signing-helper package
Date: Wed, 04 Dec 2024 23:11:59 +0000
Message-ID: <361902.patch.b9476f5e0388@nixpkgs.nixlore.dev>
In-Reply-To: <361902@nixpkgs.nixlore.dev>
References: <361902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361902/commits/b9476f5e03882520c2a60ae0c275cf04cf8badb5
X-GitHub-Login: pandanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/aw/aws-signing-helper/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-signing-helper/package.nix

diff --git a/pkgs/by-name/aw/aws-signing-helper/package.nix b/pkgs/by-name/aw/aws-signing-helper/package.nix
new file mode 100644
index 000000000000..86e26a607e73
--- /dev/null
+++ b/pkgs/by-name/aw/aws-signing-helper/package.nix
@@ -0,0 +1,26 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule rec {
+  pname = "aws-signing-helper";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "rolesanywhere-credential-helper";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-1488l381449b4z3y5zyj121drax1v0ib0xhsmdy1prsmfck1k3xx";
+  };
+  vendorHash = "sha256-QKKgBIocJoGbfs78PxNBLBi4KTDPtSuhzvsb6OBhNWQ=";
+
+  meta = {
+    description = "AWS Signing Helper for IAM Roles Anywhere";
+    homepage = "https://github.com/aws/rolesanywhere-credential-helper";
+    changelog = "https://github.com/aws/rolesanywhere-credential-helper/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    mainProgram = "aws-signing-helper";
+    maintainers = with lib.maintainers; [ pandanz ];
+  };
+}
\ No newline at end of file
