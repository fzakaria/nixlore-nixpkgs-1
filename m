From: "r17x" <ri7nz@evilfactory.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rops: init at 0.1.4
Date: Fri, 13 Dec 2024 11:11:05 +0000
Message-ID: <364869.patch.5380d6482af8@nixpkgs.nixlore.dev>
In-Reply-To: <364869@nixpkgs.nixlore.dev>
References: <364869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364869/commits/5380d6482af87011f079db46090974c66403cf22
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rops/package.nix | 34 ++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ro/rops/package.nix

diff --git a/pkgs/by-name/ro/rops/package.nix b/pkgs/by-name/ro/rops/package.nix
new file mode 100644
index 000000000000..e8887a93d241
--- /dev/null
+++ b/pkgs/by-name/ro/rops/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rops";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "gibbz00";
+    repo = "rops";
+    tag = version;
+    hash = "sha256-532rV7ISNy8vbqq8yW9FdIqj5Ei/HJKZoEocM7Vwvg8=";
+  };
+
+  cargoHash = "sha256-7+SAaIw2B+Viu3lBN+yQq5VDEC9o4THQ1LRiQ8QmnaU=";
+
+  # will true when tests is fixed from source.
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SOPS alternative in pure rust";
+    homepage = "https://gibbz00.github.io/rops";
+    changelog = "https://github.com/gibbz00/rops/blob/${version}/CHANGELOG.md";
+    mainProgram = "rops";
+    maintainers = with lib.maintainers; [ r17x ];
+    license = lib.licenses.mpl20;
+  };
+}
