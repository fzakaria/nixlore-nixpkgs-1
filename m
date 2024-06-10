From: "kilimnik" <mail@kilimnik.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sparsecat: init at 1.0.1
Date: Mon, 10 Jun 2024 17:44:33 +0000
Message-ID: <318861.patch.32bce9b7326f@nixpkgs.nixlore.dev>
In-Reply-To: <318861@nixpkgs.nixlore.dev>
References: <318861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318861/commits/32bce9b7326fb8d66d5d5bd70454402d9e277cf4
X-GitHub-Login: kilimnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparsecat/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/sp/sparsecat/package.nix

diff --git a/pkgs/by-name/sp/sparsecat/package.nix b/pkgs/by-name/sp/sparsecat/package.nix
new file mode 100644
index 000000000000..70d65b341ae2
--- /dev/null
+++ b/pkgs/by-name/sp/sparsecat/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "sparsecat";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "svenwiltink";
+    repo = "sparsecat";
+    rev = "v${version}";
+    hash = "sha256-2E5yPlLg/XtosiR//be7usDjOKWEWcAzgWFQc0nYYF0=";
+  };
+
+  vendorHash = "sha256-vxLqSmM6iSbWNlu0jz7CR9mqf9MMq3qAt26tOWwQRSc=";
+
+  subPackages = [ "cmd/sparsecat" ];
+
+  meta = {
+    description = "CLI tool that reduces bandwidth usage when transmitting sparse files";
+    homepage = "https://github.com/svenwiltink/sparsecat";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kilimnik ];
+  };
+}
