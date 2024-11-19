From: "ShawnToubeau" <shawntoubeau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] google-alloy-db-auth-proxy: init at 1.11.3
Date: Tue, 19 Nov 2024 22:35:14 +0000
Message-ID: <357420.patch.93382b5e83e7@nixpkgs.nixlore.dev>
In-Reply-To: <357420@nixpkgs.nixlore.dev>
References: <357420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357420/commits/93382b5e83e762432dbce263c21ba79dc6553dcc
X-GitHub-Login: sage-toubeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-alloydb-auth-proxy/package.nix  | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/go/google-alloydb-auth-proxy/package.nix

diff --git a/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix b/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
new file mode 100644
index 000000000000..74853ac87bec
--- /dev/null
+++ b/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "google-alloydb-auth-proxy";
+  version = "1.11.3";
+
+  src = fetchFromGitHub {
+    owner = "GoogleCloudPlatform";
+    repo = "alloydb-auth-proxy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MjLnGsZ4xoZpyjJQbBd3vihIA2sZ7AAhnW8Xtu7Au+U=";
+  };
+
+  subPackages = [ "." ];
+
+  vendorHash = "sha256-uUv/PqfuMAAwfcD2Sk36NcDoVWTrIVNxfoKM7cpFG5A=";
+
+  checkFlags = [
+    "-short"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utility for connecting securely to your AlloyDB instances";
+    longDescription = ''
+      The AlloyDB Auth Proxy is a binary that provides IAM-based authorization and encryption when connecting to an AlloyDB instance.
+
+      See the Connecting Overview page for more information on connecting to an AlloyDB instance, or the About the proxy page for details on how the AlloyDB Auth Proxy works.
+    '';
+    homepage = "https://github.com/GoogleCloudPlatform/alloydb-auth-proxy";
+    changelog = "https://github.com/GoogleCloudPlatform/alloydb-auth-proxy/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ShawnToubeau ];
+    mainProgram = "alloydb-auth-proxy";
+  };
+}
