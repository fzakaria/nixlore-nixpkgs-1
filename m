From: "r17x" <ri7nz@evilfactory.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewatch: init at 1.0.9
Date: Fri, 13 Dec 2024 12:18:41 +0000
Message-ID: <364886.patch.209185b1aeb6@nixpkgs.nixlore.dev>
In-Reply-To: <364886@nixpkgs.nixlore.dev>
References: <364886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364886/commits/209185b1aeb668228cecd786c82fc06ece3027ea
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see release: https://github.com/rescript-lang/rewatch/releases/tag/v1.0.9
---
 pkgs/by-name/re/rewatch/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/re/rewatch/package.nix

diff --git a/pkgs/by-name/re/rewatch/package.nix b/pkgs/by-name/re/rewatch/package.nix
new file mode 100644
index 000000000000..b4f030c3746c
--- /dev/null
+++ b/pkgs/by-name/re/rewatch/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  apple-sdk_11,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rewatch";
+  version = "1.0.9";
+
+  src = fetchFromGitHub {
+    owner = "rescript-lang";
+    repo = "rewatch";
+    tag = "v${version}";
+    hash = "sha256-y+0tBwGa7Fjrnd3O7CwZjapgXJojfgXBZyqAW3cz1Zk=";
+  };
+
+  cargoHash = "sha256-cZTA50gm7o+vBaRNjpZI0LQkXaHIukVTBXoYMUubZgw=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_11
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Alternative build system for the Rescript Compiler";
+    homepage = "https://github.com/rescript-lang/rewatch";
+    changelog = "https://github.com/rescript-lang/rewatch/releases/tag/v${version}";
+    mainProgram = "rewatch";
+    maintainers = with lib.maintainers; [ r17x ];
+    license = lib.licenses.mit;
+  };
+}
