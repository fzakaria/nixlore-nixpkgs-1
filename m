From: "Simon Menke" <simon.menke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-httpbin: init at 2.15.0
Date: Sat, 23 Nov 2024 19:35:11 +0000
Message-ID: <358551.patch.b2c278a0826c@nixpkgs.nixlore.dev>
In-Reply-To: <358551@nixpkgs.nixlore.dev>
References: <358551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358551/commits/b2c278a0826c27109f07781524e0aaf48b9c3fcb
X-GitHub-Login: fd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-httpbin/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/go/go-httpbin/package.nix

diff --git a/pkgs/by-name/go/go-httpbin/package.nix b/pkgs/by-name/go/go-httpbin/package.nix
new file mode 100644
index 000000000000..572422969f23
--- /dev/null
+++ b/pkgs/by-name/go/go-httpbin/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+let
+  version = "2.15.0";
+in
+buildGoModule {
+  inherit version;
+  pname = "go-httpbin";
+
+  src = fetchFromGitHub {
+    owner = "mccutchen";
+    repo = "go-httpbin";
+    rev = "v${version}";
+    hash = "sha256-B2tStlaFM48jxI7UEE9vK4aOTQZf9/UKBhPdgCQSq5Y=";
+  };
+
+  vendorHash = null;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    platforms = lib.platforms.all;
+    mainProgram = "go-httpbin";
+    description = "A reasonably complete and well-tested golang port of httpbin, with zero dependencies outside the go stdlib.";
+    homepage = "https://httpbingo.org/";
+    changelog = "https://github.com/mccutchen/go-httpbin/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fd ];
+  };
+}
