From: "Aaron Honeycutt" <aaronhoneycutt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honeyfetch: init at 0-unstable-2025-06-27
Date: Fri, 27 Jun 2025 19:03:43 +0000
Message-ID: <420610.patch.90db507805ad@nixpkgs.nixlore.dev>
In-Reply-To: <420610@nixpkgs.nixlore.dev>
References: <420610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420610/commits/90db507805ad2ba1c1d5ea7d44b6a1e54e27606b
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honeyfetch/package.nix | 29 ++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ho/honeyfetch/package.nix

diff --git a/pkgs/by-name/ho/honeyfetch/package.nix b/pkgs/by-name/ho/honeyfetch/package.nix
new file mode 100644
index 000000000000..b562c17ddc8f
--- /dev/null
+++ b/pkgs/by-name/ho/honeyfetch/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "honeyfetch";
+  version = "1.3.0";
+
+  src = fetchFromGitLab {
+    owner = "ahoneybun";
+    repo = "honeyfetch";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-07pNmfPxjrsdvWSRrFtugHeQ7BTF9bwGW0ICQDSn6Pg=";
+  };
+
+  cargoHash = "sha256-m4On01dLwpgomRfCWljSjGxUN4N3KeaN1W5zGptTIOA=";
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A classy neofetch but in Rust";
+    homepage = "https://gitlab.com/ahoneybun/honeyfetch";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ ahoneybun ];
+    mainProgram = "honeyfetch";
+    platforms = lib.platforms.all;
+  };
+})
