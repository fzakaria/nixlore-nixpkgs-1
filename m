From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmtui: init at 0.1.1
Date: Mon, 27 Jan 2025 17:45:05 +0000
Message-ID: <377364.patch.1d706ae8086e@nixpkgs.nixlore.dev>
In-Reply-To: <377364@nixpkgs.nixlore.dev>
References: <377364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377364/commits/1d706ae8086e983e95df64db5c496b64488c6ec1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[mmtui](https://github.com/SL-RU/mmtui) is a TUI interface to manage udisk2 mounts, written in rust.
---
 pkgs/by-name/mm/mmtui/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/mm/mmtui/package.nix

diff --git a/pkgs/by-name/mm/mmtui/package.nix b/pkgs/by-name/mm/mmtui/package.nix
new file mode 100644
index 000000000000..4407075258b9
--- /dev/null
+++ b/pkgs/by-name/mm/mmtui/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mmtui";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "SL-RU";
+    repo = "mmtui";
+    tag = "v${version}";
+    hash = "sha256-s+50kz6OODZ0xKz8oNF2YEzk+mLZ6gXXynl8g6Uwdo4=";
+  };
+
+  cargoHash = "sha256-9F1YMepkWksTQRrkziNhLxVJnhoDH17lSKef5kOjp3Y=";
+  useFetchCargoVendor = true;
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/SL-RU/mmtui/releases/tag/v${version}";
+    description = "TUI disk mount manager for TUI file managers";
+    homepage = "https://github.com/SL-RU/mmtui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ grimmauld ];
+    mainProgram = "mmtui";
+    platforms = lib.platforms.linux;
+  };
+}
