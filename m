From: "connerohnesorge" <conneroisu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copygen: init at v0.4.1
Date: Mon, 30 Jun 2025 23:15:00 +0000
Message-ID: <421359.patch.69cead47f9cd@nixpkgs.nixlore.dev>
In-Reply-To: <421359@nixpkgs.nixlore.dev>
References: <421359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421359/commits/69cead47f9cd7484004fd5a7f692b41d7dd0ce3b
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copygen/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/co/copygen/package.nix

diff --git a/pkgs/by-name/co/copygen/package.nix b/pkgs/by-name/co/copygen/package.nix
new file mode 100644
index 000000000000..8457068e4162
--- /dev/null
+++ b/pkgs/by-name/co/copygen/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "copygen";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "switchupcb";
+    repo = "copygen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gdoUvTla+fRoYayUeuRha8Dkix9ACxlt0tkac0CRqwA=";
+  };
+
+  vendorHash = "sha256-dOIGGZWtr8F82YJRXibdw3MvohLFBQxD+Y4OkZIJc2s=";
+  subPackages = [ "." ];
+  proxyVendor = true;
+
+  meta = {
+    description = "Command-line and programmatic Go code generator that generates custom type-based code";
+    homepage = "https://github.com/switchupcb/copygen";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "copygen";
+    maintainers = with lib.maintainers; [ connerohnesorge ];
+  };
+})
