From: "Yash Garg" <me@yashgarg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termsnap: init at 0.3.0
Date: Wed, 17 Jul 2024 19:12:43 +0000
Message-ID: <327997.patch.61c406bef524@nixpkgs.nixlore.dev>
In-Reply-To: <327997@nixpkgs.nixlore.dev>
References: <327997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327997/commits/61c406bef52470fecd5eebbd79511da174393837
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termsnap/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/te/termsnap/package.nix

diff --git a/pkgs/by-name/te/termsnap/package.nix b/pkgs/by-name/te/termsnap/package.nix
new file mode 100644
index 000000000000..55648f690d14
--- /dev/null
+++ b/pkgs/by-name/te/termsnap/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "termsnap";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "tomcur";
+    repo = "termsnap";
+    rev = "termsnap-v${version}";
+    sha256 = "sha256-FTgbbiDlHXGjkv3a2TAxjAqdClWkuteyUrtjQ8fMSIs=";
+  };
+
+  cargoSha256 = "sha256-hXlRkqcMHFEAnm883Q8sR8gcEbSNMutoJQsMW2M5wOY=";
+
+  meta = with lib; {
+    description = "Create SVGs from terminal output";
+    homepage = "https://github.com/tomcur/termsnap";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yash-garg ];
+    mainProgram = "termsnap";
+  };
+}
