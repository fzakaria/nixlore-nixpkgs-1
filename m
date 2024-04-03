From: "Scott Windsor" <swindsor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docpars: init 0.3.0
Date: Wed, 03 Apr 2024 02:57:43 +0000
Message-ID: <301129.patch.46e19f544461@nixpkgs.nixlore.dev>
In-Reply-To: <301129@nixpkgs.nixlore.dev>
References: <301129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301129/commits/46e19f54446105b8c1ba1aff06443debf0190143
X-GitHub-Login: sentientmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docpars/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/do/docpars/package.nix

diff --git a/pkgs/by-name/do/docpars/package.nix b/pkgs/by-name/do/docpars/package.nix
new file mode 100644
index 000000000000..fd5f8125ccfa
--- /dev/null
+++ b/pkgs/by-name/do/docpars/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "docpars";
+  version = "v0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "denisidoro";
+    repo = "docpars";
+    rev = version;
+    hash = "sha256-gp1fOSTlDyOZ007jvsq4LgGRumn1946rmWqzU7qEDjo=";
+  };
+
+
+  cargoHash = "sha256-q/1AL4Q6WIRi1hnWOxmi7w6N7r4hLRUeOifritY24a0=";
+
+  meta = with lib; {
+    description = "An ultra-fast parser for declarative command-line options for your shell scripts";
+    homepage = "https://github.com/denisidoro/docpars";
+    maintainers = with maintainers; [ sentientmonkey ];
+    license = licenses.asl20;
+    mainProgram = "docpars";
+  };
+}
