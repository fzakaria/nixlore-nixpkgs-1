From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucola: init at 0.4.1
Date: Thu, 12 Sep 2024 03:53:11 +0000
Message-ID: <341286.patch.d9b684cda479@nixpkgs.nixlore.dev>
In-Reply-To: <341286@nixpkgs.nixlore.dev>
References: <341286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341286/commits/d9b684cda479a18325f40c51006838dd00f79ea3
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexis Hildebrandt <afh@surryhill.net>
Co-authored-by: Aleksana <me@aleksana.moe>
---
 pkgs/by-name/ru/rucola/package.nix | 56 ++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ru/rucola/package.nix

diff --git a/pkgs/by-name/ru/rucola/package.nix b/pkgs/by-name/ru/rucola/package.nix
new file mode 100644
index 000000000000..f39186d6118c
--- /dev/null
+++ b/pkgs/by-name/ru/rucola/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  oniguruma,
+  stdenv,
+  apple-sdk_11,
+  darwinMinVersionHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rucola";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "Linus-Mussmaecher";
+    repo = "rucola";
+    rev = "v${version}";
+    hash = "sha256-FeQPf9sCEqypvB8VrGa1nnXmxlqo6K4fpLkJakbysvI=";
+  };
+
+  cargoHash = "sha256-5TvJ8h/kmXG9G7dl5/gIYhVgvmqmm24BmOJzdKVJ+uY=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      oniguruma
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+      (darwinMinVersionHook "10.13")
+    ];
+
+  env = {
+    RUSTONIG_SYSTEM_LIBONIG = true;
+  };
+
+  # Fails on Darwin
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=io::file_tracker::tests::test_watcher_rename"
+  ];
+
+  meta = {
+    description = "Terminal-based markdown note manager";
+    homepage = "https://github.com/Linus-Mussmaecher/rucola";
+    changelog = "https://github.com/Linus-Mussmaecher/rucola/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ donovanglover ];
+    mainProgram = "rucola";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
