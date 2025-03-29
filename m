From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybackurls: init at 0.1.0
Date: Sat, 29 Mar 2025 10:10:14 +0000
Message-ID: <394254.patch.991f6229ad78@nixpkgs.nixlore.dev>
In-Reply-To: <394254@nixpkgs.nixlore.dev>
References: <394254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394254/commits/991f6229ad785c57ea05e0717bd29e60e05060ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to fetch all the URLs that the Wayback Machine knows about for a domain

https://github.com/tomnomnom/waybackurls
---
 pkgs/by-name/wa/waybackurls/package.nix | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/wa/waybackurls/package.nix

diff --git a/pkgs/by-name/wa/waybackurls/package.nix b/pkgs/by-name/wa/waybackurls/package.nix
new file mode 100644
index 000000000000..aab020b0806c
--- /dev/null
+++ b/pkgs/by-name/wa/waybackurls/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "waybackurls";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "tomnomnom";
+    repo = "waybackurls";
+    tag = "v${version}";
+    hash = "sha256-aX6pCEp2809oYn1BUwdfKzJzMttnZItGXC1QL4yMztg=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Tool to fetch all the URLs that the Wayback Machine knows about for a domain";
+    homepage = "https://github.com/tomnomnom/waybackurls";
+    changelog = "https://github.com/tomnomnom/waybackurls/releases/tag/${src.tag}";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "waybackurls";
+  };
+}
