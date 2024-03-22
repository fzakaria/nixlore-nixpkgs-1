From: "ShaddyDC" <shaddythefirst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-autoinherit: Init 0.1.4
Date: Fri, 22 Mar 2024 10:29:44 +0000
Message-ID: <298011.patch.3bd4065c22b2@nixpkgs.nixlore.dev>
In-Reply-To: <298011@nixpkgs.nixlore.dev>
References: <298011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298011/commits/3bd4065c22b278f7e2fff02b3edd742f24457681
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-autoinherit/package.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-autoinherit/package.nix

diff --git a/pkgs/by-name/ca/cargo-autoinherit/package.nix b/pkgs/by-name/ca/cargo-autoinherit/package.nix
new file mode 100644
index 000000000000..360a5a18679d
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-autoinherit/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-autoinherit";
+  version = "0.1.4";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-4ETE7fgleCTcBLfKnBfKcfcB8vMTE5BhzIKsj+3UR+k=";
+  };
+
+  cargoHash = "sha256-9hhrVkC1xB2E/vatkiM4PIJyXq+0GDoqlgXZXc8WehU=";
+
+  meta = with lib; {
+    description = "A Cargo subcommand to automatically DRY up your `Cargo.toml` manifests in a workspace";
+    homepage = "https://github.com/mainmatter/cargo-autoinherit";
+    license = with licenses; [asl20 mit];
+    maintainers = with maintainers; [shaddydc];
+  };
+}
