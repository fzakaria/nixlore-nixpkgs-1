From: "qwqawawow" <eihqnh@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podlet: init at 0.3.0
Date: Tue, 08 Oct 2024 13:22:09 +0000
Message-ID: <347281.patch.29150b9a1cf2@nixpkgs.nixlore.dev>
In-Reply-To: <347281@nixpkgs.nixlore.dev>
References: <347281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347281/commits/29150b9a1cf2036381798f90268df6c56392d0d5
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podlet/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/po/podlet/package.nix

diff --git a/pkgs/by-name/po/podlet/package.nix b/pkgs/by-name/po/podlet/package.nix
new file mode 100644
index 000000000000..c759da032181
--- /dev/null
+++ b/pkgs/by-name/po/podlet/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "podlet";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "podlet";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-STkYCaXBoQSmFKpMdsKzqFGXHh9s0jeGi5K2itj8jmc=";
+  };
+
+  cargoHash = "sha256-G+X9b4PAQ+1TkzGIs1g+qz7HYjwPJ/CvaHMiOAn3dV8=";
+
+  meta = {
+    description = "Generate Podman Quadlet files from a Podman command, compose file, or existing object";
+    homepage = "https://github.com/containers/podlet";
+    changelog = "https://github.com/containers/podlet/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ qwqawawow ];
+    mainProgram = "podlet";
+  };
+}
