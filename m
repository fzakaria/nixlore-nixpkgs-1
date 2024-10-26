From: "Joonas Rautiola" <joonas@rautiola.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sshified: init at 1.2.1
Date: Sat, 26 Oct 2024 21:33:12 +0000
Message-ID: <351532.patch.af9e3bb5abf3@nixpkgs.nixlore.dev>
In-Reply-To: <351532@nixpkgs.nixlore.dev>
References: <351532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351532/commits/af9e3bb5abf3ac351d3b96fd9dd745e7d784dbd3
X-GitHub-Login: joinemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshified/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ss/sshified/package.nix

diff --git a/pkgs/by-name/ss/sshified/package.nix b/pkgs/by-name/ss/sshified/package.nix
new file mode 100644
index 000000000000..56498841a3d6
--- /dev/null
+++ b/pkgs/by-name/ss/sshified/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "sshified";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "hoffie";
+    repo = "sshified";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-oCeuQ4Do+Lyqsf8hBH9qvLxWbWQlqol481VrbnAW2ic=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.Version=${version}"
+  ];
+
+  subPackages = [ "." ];
+
+  meta = {
+    description = "Proxy HTTP requests through SSH";
+    homepage = "https://github.com/hoffie/sshified";
+    changelog = "https://github.com/hoffie/sshified/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ joinemm ];
+    mainProgram = "sshified";
+  };
+}
