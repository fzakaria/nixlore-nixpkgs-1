From: "Sean Murphy" <sean@gopaddy.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ogen: init at 1.4.1
Date: Mon, 19 Aug 2024 08:36:16 +0000
Message-ID: <335762.patch.25ff73017d92@nixpkgs.nixlore.dev>
In-Reply-To: <335762@nixpkgs.nixlore.dev>
References: <335762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335762/commits/25ff73017d9268a2034c92af2ffc7d2405e0be25
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../og/ogen/modify-version-handling.patch     | 16 +++++++++
 pkgs/by-name/og/ogen/package.nix              | 35 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/og/ogen/modify-version-handling.patch
 create mode 100644 pkgs/by-name/og/ogen/package.nix

diff --git a/pkgs/by-name/og/ogen/modify-version-handling.patch b/pkgs/by-name/og/ogen/modify-version-handling.patch
new file mode 100644
index 000000000000..892c29a24e9a
--- /dev/null
+++ b/pkgs/by-name/og/ogen/modify-version-handling.patch
@@ -0,0 +1,16 @@
+diff --git a/internal/ogenversion/ogenversion.go b/internal/ogenversion/ogenversion.go
+index 5db622d3..fe71f95e 100644
+--- a/internal/ogenversion/ogenversion.go
++++ b/internal/ogenversion/ogenversion.go
+@@ -17,9 +17,9 @@ var getOnce struct {
+ 
+ func getOgenVersion(m *debug.Module) (string, bool) {
+ 	if m == nil || m.Path != "github.com/ogen-go/ogen" {
+-		return "", false
++		return "1.4.1", true
+ 	}
+-	return m.Version, true
++	return "1.4.1", true
+ }
+ 
+ func getInfo() (Info, bool) {
diff --git a/pkgs/by-name/og/ogen/package.nix b/pkgs/by-name/og/ogen/package.nix
new file mode 100644
index 000000000000..b65631cc89a8
--- /dev/null
+++ b/pkgs/by-name/og/ogen/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "ogen";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "ogen-go";
+    repo = "ogen";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-SwJY9VQafclAxEQ/cbRJALvMLlnSIItIOz92XzuCoCk=";
+  };
+
+  vendorHash = "sha256-IxG7y0Zy0DerCh5DRdSWSaD643BG/8Wj2wuYvkn+XzE=";
+
+  patches = [ ./modify-version-handling.patch ];
+
+  subPackages = [
+    "cmd/ogen"
+    "cmd/jschemagen"
+  ];
+
+  meta = {
+    description = "OpenAPI v3 Code Generator for Go";
+    homepage = "https://github.com/ogen-go/ogen";
+    changelog = "https://github.com/ogen-go/ogen/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ seanrmurphy ];
+    mainProgram = "ogen";
+  };
+}
