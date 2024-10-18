From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hickory-util: init at 0.24.1
Date: Fri, 18 Oct 2024 17:40:15 +0000
Message-ID: <349584.patch.f170026b65a9@nixpkgs.nixlore.dev>
In-Reply-To: <349584@nixpkgs.nixlore.dev>
References: <349584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349584/commits/f170026b65a94a501ae98ff2a7a23362752a61fb
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-util/package.nix | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/hi/hickory-util/package.nix

diff --git a/pkgs/by-name/hi/hickory-util/package.nix b/pkgs/by-name/hi/hickory-util/package.nix
new file mode 100644
index 000000000000..a3ac8f3b9ff7
--- /dev/null
+++ b/pkgs/by-name/hi/hickory-util/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "hickory-util";
+  version = "0.24.1";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-cDFKsD/6LmMrMZ5B2eC7ACmmh0Sxfnd3Y2KRbZ4e0yY=";
+  };
+
+  cargoHash = "sha256-8XDl+05cFcN+oZZMGUHS53QawKm+DiKPTIkU/HmP9dY=";
+
+  meta = {
+    description = "CLI utilities for Hickory DNS client";
+    homepage = "https://github.com/hickory-dns/hickory-dns/";
+    maintainers = with lib.maintainers; [ nartsiss ];
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+  };
+}
