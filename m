From: "Arne" <arne@zillhardt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calcli: init at 0.0.6-unstable-2025-03-27
Date: Mon, 26 May 2025 18:42:01 +0000
Message-ID: <411196.patch.e304c22a2b19@nixpkgs.nixlore.dev>
In-Reply-To: <411196@nixpkgs.nixlore.dev>
References: <411196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411196/commits/e304c22a2b196a7b2b7e3e115459ee358d9f9f52
X-GitHub-Login: Arne-Zillhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calcli/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ca/calcli/package.nix

diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
new file mode 100644
index 000000000000..9f02e574b500
--- /dev/null
+++ b/pkgs/by-name/ca/calcli/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule {
+  pname = "CalCLI";
+  version = "0.0.6-unstable-2025-03-27";
+
+  src = fetchFromGitHub {
+    owner = "n0rdy";
+    repo = "calcli";
+    rev = "62dd0320602691672de5c0dd3074502882a8e316";
+    hash = "sha256-m970M/BlL1Z7D7/DhOtZVNO+qkKhlU+DAlpzrYMMOVw=";
+  };
+
+  vendorHash = "sha256-knNmeM/i9ltdaxmLSsfQA/gK6Uwb4Of9r9cxXKkXP5Y=";
+
+  meta = {
+    description = "Cross-platform CLI calculator app with a rich set of features";
+    homepage = "https://github.com/n0rdy/calcli";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "calcli";
+    maintainers = with lib.maintainers; [
+      arne-zillhardt
+    ];
+  };
+}
