From: "scientiac" <thescientiac@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haylxon: init at 1.0.0
Date: Sat, 20 Jul 2024 12:16:32 +0000
Message-ID: <328651.patch.5e164bd35434@nixpkgs.nixlore.dev>
In-Reply-To: <328651@nixpkgs.nixlore.dev>
References: <328651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328651/commits/5e164bd35434ceac77dddbc8bd01958bad5e13ea
X-GitHub-Login: scientiac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haylxon: remove overuse of `with lib;`
---
 pkgs/by-name/ha/haylxon/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ha/haylxon/package.nix

diff --git a/pkgs/by-name/ha/haylxon/package.nix b/pkgs/by-name/ha/haylxon/package.nix
new file mode 100644
index 000000000000..c4a781d7cde6
--- /dev/null
+++ b/pkgs/by-name/ha/haylxon/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "haylxon";
+  version = "1.0.0";
+
+  src = fetchCrate {
+    inherit version;
+    pname = "hxn";
+    hash = "sha256-zAqYaPtbXqC1YFzCL8EwE1HhuSqVl5lAfnAftwBvnoE=";
+  };
+
+  cargoHash = "sha256-6vVsm4gdcFCxKvvmOi3wlHkFoZp8CG+u50NfxIZqCl8=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+
+  meta = {
+    description = "Save screenshots of urls and webpages from terminal";
+    homepage = "https://github.com/pwnwriter/haylxon";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ scientiac ];
+    mainProgram = "hxn";
+  };
+}
