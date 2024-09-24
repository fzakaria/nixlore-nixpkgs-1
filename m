From: "Thom Cameron" <thomcm@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] isw: init at 0.3.0
Date: Tue, 24 Sep 2024 12:58:16 +0000
Message-ID: <344207.patch.e0592e3efe62@nixpkgs.nixlore.dev>
In-Reply-To: <344207@nixpkgs.nixlore.dev>
References: <344207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344207/commits/e0592e3efe6201f1d28b9b6ecf0e59055bb1b64a
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isw/default.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/is/isw/default.nix

diff --git a/pkgs/by-name/is/isw/default.nix b/pkgs/by-name/is/isw/default.nix
new file mode 100644
index 000000000000..5665794d3024
--- /dev/null
+++ b/pkgs/by-name/is/isw/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "isw";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    owner = "thom-cameron";
+    repo = pname;
+    rev = version;
+    hash = "sha256-1gbh5Bfv/HW+UmHgdLScodPBY4qoOTJtJwMdkOk9/v4=";
+  };
+
+  cargoHash = "sha256-LpKiP7bwiNEUXYvQsUG//wqOwGmg2UD3DA0Gb2h7kMw=";
+
+  meta = with lib; {
+    description = "a simple terminal stopwatch application";
+    homepage = "https://gitlab.com/thom-cameron/isw";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [thom-cameron];
+  };
+}
