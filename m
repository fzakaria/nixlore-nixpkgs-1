From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsinfo: init at 0.1.41
Date: Sun, 20 Oct 2024 07:17:04 +0000
Message-ID: <349951.patch.a7ad1c182b04@nixpkgs.nixlore.dev>
In-Reply-To: <349951@nixpkgs.nixlore.dev>
References: <349951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349951/commits/a7ad1c182b0452bdb62dda9994a9562ec0cc6119
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsinfo/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/tl/tlsinfo/package.nix

diff --git a/pkgs/by-name/tl/tlsinfo/package.nix b/pkgs/by-name/tl/tlsinfo/package.nix
new file mode 100644
index 000000000000..197367dd3a21
--- /dev/null
+++ b/pkgs/by-name/tl/tlsinfo/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "tlsinfo";
+  version = "0.1.41";
+
+  src = fetchFromGitHub {
+    owner = "paepckehh";
+    repo = "tlsinfo";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-II5/UDWVeEoupM1Ijty2A9M/qwWA2/b4Y68lTkxnJ9o=";
+  };
+
+  vendorHash = "sha256-IyinAjgK4vm+TkSGQq+XnY9BESsNvXgz84BRzNyZtJY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    changelog = "https://github.com/paepckehh/tlsinfo/releases/tag/v${version}";
+    homepage = "https://paepcke.de/tlsinfo";
+    description = "Tool to analyze and troubleshoot TLS connections";
+    license = lib.licenses.bsd3;
+    mainProgram = "tlsinfo";
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+}
