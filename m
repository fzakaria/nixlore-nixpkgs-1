From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] tmarkdown: init at 0-unstable-2026-12-03
Date: Mon, 30 Nov 2026 02:27:38 +0000
Message-ID: <595331.patch.cb8af7557efa@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/cb8af7557efa7a5906c01c4b200fd317d919c532
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmarkdown/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/tm/tmarkdown/package.nix

diff --git a/pkgs/by-name/tm/tmarkdown/package.nix b/pkgs/by-name/tm/tmarkdown/package.nix
new file mode 100644
index 000000000000..7458eeb211ef
--- /dev/null
+++ b/pkgs/by-name/tm/tmarkdown/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tmarkdown";
+  version = "0-unstable-2026-12-03";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "desktop-app";
+    repo = "tmarkdown";
+    rev = "dd7cf4866be733acc1e22becc257143f4720c198";
+    hash = "sha256-CUKGiB0XCuGtEI50Ebmkr4aIX1GH+FdC8PpeunYGxU4=";
+  };
+
+  cargoHash = "sha256-LIsffdHVfhQE+cRHQq/FN8pU7zcnELDgIGAtFGw1dIQ=";
+
+  postPatch = ''
+    substituteInPlace ./ffi/Cargo.toml \
+      --replace-fail 'crate-type = ["rlib", "staticlib"]' \
+                     'crate-type = ["cdylib"]'
+  '';
+
+  postInstall = ''
+    install -Dm644 include/tmarkdown.h -t "$out/include/tmarkdown"
+  '';
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
+
+  cargoBuildFlags = [ "--package=tmarkdown-c" ];
+
+  meta = {
+    description = "Markdown parser of cmark-gfm in safe Rust, for Telegram Desktop";
+    homepage = "https://github.com/desktop-app/tmarkdown";
+    license = lib.licenses.AND [
+      lib.licenses.mit
+      lib.licenses.bsd2
+    ];
+    maintainers = with lib.maintainers; [ nickcao ];
+  };
+})
