From: "0nyr" <rascoussier.florian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdfannots2json: init at 1.0.16
Date: Mon, 29 Jan 2024 20:57:40 +0000
Message-ID: <284837.patch.434839e47100@nixpkgs.nixlore.dev>
In-Reply-To: <284837@nixpkgs.nixlore.dev>
References: <284837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284837/commits/434839e471002e477b5af2a327c1b4303d311f3f
X-GitHub-Login: 0nyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfannots2json/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdfannots2json/package.nix

diff --git a/pkgs/by-name/pd/pdfannots2json/package.nix b/pkgs/by-name/pd/pdfannots2json/package.nix
new file mode 100644
index 000000000000..b22dae023bdb
--- /dev/null
+++ b/pkgs/by-name/pd/pdfannots2json/package.nix
@@ -0,0 +1,22 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "pdfannots2json";
+  version = "1.0.16";
+
+  src = fetchFromGitHub {
+    owner = "mgmeyers";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-qk4OSws/6SevN/Q0lsyxw+fZkm2uy1WwOYYL7CB7QUk=";  # Replace with the correct sha256
+  };
+
+  vendorHash = null; 
+
+  meta = with lib; {
+    homepage = "https://github.com/mgmeyers/pdfannots2json";
+    license = licenses.agpl3;
+    description = "A tool to convert PDF annotations to JSON";
+    maintainers = with maintainers; [ _0nyr ];
+  };
+}
