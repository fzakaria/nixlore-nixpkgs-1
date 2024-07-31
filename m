From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] mdbook-yml-header: init at 0.1.4
Date: Wed, 31 Jul 2024 14:23:39 +0000
Message-ID: <331306.patch.78a6137855fe@nixpkgs.nixlore.dev>
In-Reply-To: <331306@nixpkgs.nixlore.dev>
References: <331306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331306/commits/78a6137855fe089f3898000cca460bc2d830f2f5
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-yml-header/package.nix | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-yml-header/package.nix

diff --git a/pkgs/by-name/md/mdbook-yml-header/package.nix b/pkgs/by-name/md/mdbook-yml-header/package.nix
new file mode 100644
index 000000000000..58d09cbf29ac
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-yml-header/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+let
+  pname = "mdbook-yml-header";
+  version = "0.1.4";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-qRAqZUKOiXTh4cJjczBQ9zAL6voaDvko7elfE6eB2jA=";
+  };
+
+  cargoHash = "sha256-cn+R36koBSEp+wKtCQJK/L+mxeb8sHkZu8kWYRigIvw=";
+
+  meta = {
+    description = "MdBook preprocessor for removing yml header within --- (front-matter)";
+    homepage = "https://github.com/dvogt23/mdbook-yml-header";
+    license = lib.licenses.mpl20;
+    mainProgram = "mdbook-yml-header";
+    maintainers = [ lib.maintainers.pinage404 ];
+  };
+}
