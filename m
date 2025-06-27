From: "Morgan Hager" <goose121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] exfetch: init at 1.3.5
Date: Fri, 27 Jun 2025 21:28:27 +0000
Message-ID: <420636.patch.81cacaa8eea3@nixpkgs.nixlore.dev>
In-Reply-To: <420636@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636/commits/81cacaa8eea3b4eba6450aeaa74b9abb8aabcc1f
X-GitHub-Login: goose121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exfetch/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ex/exfetch/package.nix

diff --git a/pkgs/by-name/ex/exfetch/package.nix b/pkgs/by-name/ex/exfetch/package.nix
new file mode 100644
index 000000000000..d364401cde24
--- /dev/null
+++ b/pkgs/by-name/ex/exfetch/package.nix
@@ -0,0 +1,32 @@
+{
+  crystal,
+  fetchFromGitea,
+  lib,
+}:
+
+crystal.buildCrystalPackage rec {
+  pname = "exfetch";
+  version = "1.3.5";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "Izder456";
+    repo = "exfetch";
+    tag = version;
+    hash = "sha256-Dw6NQBcPNpmLWClJ3uPBPPOF5WBMULAn2vEIl4ewkec=";
+    fetchSubmodules = true;
+  };
+
+  buildPhase = "make";
+
+  doCheck = false;
+
+  meta = {
+    description = "Shell-extensible fetching utility aiming to be a spiritual successor to crfetch, written in crystal";
+    mainProgram = "exfetch";
+    homepage = "https://codeberg.org/Izder456/exfetch";
+    license = lib.licenses.isc;
+    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
+    maintainers = with lib.maintainers; [ goose121 ];
+  };
+}
