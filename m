From: "oosquare" <oosquare@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biliup-rs: init at 0.2.2
Date: Tue, 18 Feb 2025 04:17:19 +0000
Message-ID: <383008.patch.a5c20f153745@nixpkgs.nixlore.dev>
In-Reply-To: <383008@nixpkgs.nixlore.dev>
References: <383008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383008/commits/a5c20f1537459003ce5725461ed268155ef7782a
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biliup-rs/package.nix | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/bi/biliup-rs/package.nix

diff --git a/pkgs/by-name/bi/biliup-rs/package.nix b/pkgs/by-name/bi/biliup-rs/package.nix
new file mode 100644
index 000000000000..302e74f01a62
--- /dev/null
+++ b/pkgs/by-name/bi/biliup-rs/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+
+  python3,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "biliup-rs";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "biliup";
+    repo = "biliup-rs";
+    tag = "v${version}";
+    hash = "sha256-Wpi5ONOzWL/NUUuIR4jaDcJFq7ZIYi7gkIxFIU3SLVY=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    sqlite
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-4SH7ux15Sm7NJDY79x9O7oahvbjS4kZzzY/9UsLDq0U=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/biliup/biliup-rs/releases/tag/v${version}";
+    description = "CLI tool for uploading videos to Bilibili";
+    homepage = "https://biliup.github.io/biliup-rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ oosquare ];
+    mainProgram = "biliup";
+    platforms = lib.platforms.all;
+  };
+}
