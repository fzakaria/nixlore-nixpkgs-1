From: "beeb" <703631+beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lintspec: init at 0.2.0
Date: Thu, 20 Feb 2025 07:40:08 +0000
Message-ID: <383585.patch.0ce84d6fc32d@nixpkgs.nixlore.dev>
In-Reply-To: <383585@nixpkgs.nixlore.dev>
References: <383585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383585/commits/0ce84d6fc32d86d54089c5817551e710c307bbf9
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lintspec/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/li/lintspec/package.nix

diff --git a/pkgs/by-name/li/lintspec/package.nix b/pkgs/by-name/li/lintspec/package.nix
new file mode 100644
index 000000000000..83c02c12e97a
--- /dev/null
+++ b/pkgs/by-name/li/lintspec/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lintspec";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "beeb";
+    repo = "lintspec";
+    tag = "v${version}";
+    hash = "sha256-qxr3gRJx7n11KJ09lMDUhvgMXh79DNeG7NYNFe1qYRY=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-qn7Z99wEGiR79vDj6Zpr+TLw6FTgL/ka9YIei66cOds=";
+
+  meta = {
+    description = "Blazingly fast linter for NatSpec comments in Solidity code";
+    homepage = "https://github.com/beeb/lintspec";
+    changelog = "https://github.com/beeb/lintspec/releases/tag/v${version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ beeb ];
+    mainProgram = "lintspec";
+  };
+}
