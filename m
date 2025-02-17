From: "Frede Braendstrup" <frederikbraendstrup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginko: init at 0.0.8
Date: Mon, 17 Feb 2025 09:52:32 +0000
Message-ID: <382791.patch.0270ce345450@nixpkgs.nixlore.dev>
In-Reply-To: <382791@nixpkgs.nixlore.dev>
References: <382791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382791/commits/0270ce345450e9bbdb6470158f08ab18940d3778
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/ginko/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/gi/ginko/package.nix

diff --git a/pkgs/by-name/gi/ginko/package.nix b/pkgs/by-name/gi/ginko/package.nix
new file mode 100644
index 000000000000..fc73e339f3c4
--- /dev/null
+++ b/pkgs/by-name/gi/ginko/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ginko";
+  version = "0.0.8";
+
+  src = fetchFromGitHub {
+    owner = "Schottkyc137";
+    repo = "ginko";
+    tag = "v${version}";
+    hash = "sha256-lk+iZclni6jAkvN5/62YobFBAdwTUOfd5v7Fs8M6MQo=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-7VwvFDjwUZechUrkxnXPFN6aMkr9KJkV81rpOZJHr8E=";
+
+  meta = {
+    description = "Device-tree source parser, analyzer and language server";
+    maintainers = [ lib.maintainers.fredeb ];
+    license = lib.licenses.mit;
+    homepage = "https://github.com/Schottkyc137/ginko";
+    changelog = "https://github.com/Schottkyc137/ginko/releases/tag/v${version}/CHANGELOG.md";
+  };
+}
