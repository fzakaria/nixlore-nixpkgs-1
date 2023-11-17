From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ludtwig: init at 0.8.0
Date: Fri, 17 Nov 2023 10:47:06 +0000
Message-ID: <268083.patch.7aaa764930c8@nixpkgs.nixlore.dev>
In-Reply-To: <268083@nixpkgs.nixlore.dev>
References: <268083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268083/commits/7aaa764930c8873cf818d7d2d7222079cdcdc16b
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludtwig/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/lu/ludtwig/package.nix

diff --git a/pkgs/by-name/lu/ludtwig/package.nix b/pkgs/by-name/lu/ludtwig/package.nix
new file mode 100644
index 000000000000..31e80c5d19dc
--- /dev/null
+++ b/pkgs/by-name/lu/ludtwig/package.nix
@@ -0,0 +1,24 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ludtwig";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "MalteJanz";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-WF3tEf3SuXiH35Ny4RGLzvEW7yMsFcnVTX52e5qvK5g=";
+  };
+
+  checkType = "debug";
+
+  cargoHash = "sha256-AbT8Jv6v7EVPX5mIplKaBkGrVonA8YWlMvo46coFMzk=";
+
+  meta = with lib; {
+    description = "Linter / Formatter for Twig template files which respects HTML and your time.";
+    homepage = "https://github.com/MalteJanz/ludtwig";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shyim ];
+  };
+}
