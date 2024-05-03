From: "Eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tauri-beta: fix code review issues
Date: Fri, 03 May 2024 14:34:49 +0000
Message-ID: <308819.patch.3acf70a7b04b@nixpkgs.nixlore.dev>
In-Reply-To: <308819@nixpkgs.nixlore.dev>
References: <308819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308819/commits/3acf70a7b04b7847a3708461746d94950e1dda5e
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-tauri-beta/deafult.nix   | 57 +++++++++++++++++++
 .../tools/rust/cargo-tauri/beta.nix           | 46 ---------------
 2 files changed, 57 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/development/tools/rust/cargo-tauri-beta/deafult.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-tauri/beta.nix

diff --git a/pkgs/development/tools/rust/cargo-tauri-beta/deafult.nix b/pkgs/development/tools/rust/cargo-tauri-beta/deafult.nix
new file mode 100644
index 000000000000..63b93068bcef
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-tauri-beta/deafult.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, openssl
+, pkg-config
+, glibc
+, libsoup
+, cairo
+, gtk3
+, webkitgtk
+, darwin
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
+in
+rustPlatform.buildRustPackage rec {
+  src = fetchFromGitHub {
+    owner = "tauri-apps";
+    repo = "tauri";
+    rev = "tauri-v2.0.0-beta.17";
+    hash = "sha256-M+L8R4DIiWBVYFSBYc6rcsxEqJipDfK0R5KqSTldQjE";
+  };
+
+  # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
+  # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
+  sourceRoot = "${src.name}/tooling/cli";
+
+  cargoHash = "sha256-45R8oyWwI1rgclhC7jehZQrDEPanJPqLSpg0v6TimQo=";
+
+  nativeBuildInputs = [ 
+	    pkg-config
+	  ];
+	
+	  buildInputs = [ 
+	    openssl
+	  ] 
+	  ++ lib.optionals stdenv.isLinux [ 
+	    glibc libsoup cairo gtk3 webkitgtk 
+	  ]
+	  ++ lib.optionals stdenv.isDarwin [ 
+	    CoreServices 
+	    Security 
+	    SystemConfiguration 
+	  ];
+	  
+	  strictDeps = true;
+
+  meta = {
+	    description = "Build smaller, faster, and more secure desktop applications with a web frontend";
+	    homepage = "https://tauri.app/";
+	    license = with lib.licenses; [ asl20 /* or */ mit ];
+	    mainProgram = "cargo-tauri-beta";
+	    maintainers = with lib.maintainers; [ dit7ya happysalada ];
+	  };
+	}
\ No newline at end of file
diff --git a/pkgs/development/tools/rust/cargo-tauri/beta.nix b/pkgs/development/tools/rust/cargo-tauri/beta.nix
deleted file mode 100644
index 1b31b2d9e9d9..000000000000
--- a/pkgs/development/tools/rust/cargo-tauri/beta.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, openssl
-, pkg-config
-, glibc
-, libsoup
-, cairo
-, gtk3
-, webkitgtk
-, darwin
-}:
-
-let
-  inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
-in
-rustPlatform.buildRustPackage rec {
-  pname = "tauri";
-  version = "2.0.0-beta.17";
-
-  src = fetchFromGitHub {
-    owner = "tauri-apps";
-    repo = pname;
-    rev = "tauri-v${version}";
-    hash = "sha256-M+L8R4DIiWBVYFSBYc6rcsxEqJipDfK0R5KqSTldQjE";
-  };
-
-  # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
-  # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
-  sourceRoot = "${src.name}/tooling/cli";
-
-  cargoHash = "sha256-45R8oyWwI1rgclhC7jehZQrDEPanJPqLSpg0v6TimQo=";
-
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.isLinux [ glibc libsoup cairo gtk3 webkitgtk ]
-    ++ lib.optionals stdenv.isDarwin [ CoreServices Security SystemConfiguration ];
-  nativeBuildInputs = [ pkg-config ];
-
-  meta = with lib; {
-    description = "Build smaller, faster, and more secure desktop applications with a web frontend";
-    mainProgram = "cargo-tauri-beta";
-    homepage = "https://tauri.app/";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ dit7ya happysalada ];
-  };
-}
\ No newline at end of file
