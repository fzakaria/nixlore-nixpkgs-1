From: "0nyr" <rascoussier.florian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdfannots2json: init at 1.0.16
Date: Mon, 29 Jan 2024 21:24:13 +0000
Message-ID: <284841.patch.a255bb955316@nixpkgs.nixlore.dev>
In-Reply-To: <284841@nixpkgs.nixlore.dev>
References: <284841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284841/commits/a255bb955316a2932a8e926b9919f5ea2504a5ed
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
index 000000000000..76409ec940c5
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
