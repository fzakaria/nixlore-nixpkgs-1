From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] litestar: build for all python version
Date: Mon, 20 Jan 2025 04:52:18 +0000
Message-ID: <375236.patch.42d2677d092a@nixpkgs.nixlore.dev>
In-Reply-To: <375236@nixpkgs.nixlore.dev>
References: <375236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375236/commits/42d2677d092a8cce78ec41238a9f91d8879e55f6
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a8874b6eeb7..6969c03ce673 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7544,6 +7544,10 @@ self: super: with self; {
 
   litemapy = callPackage ../development/python-modules/litemapy { };
 
+  litestar = toPythonModule (pkgs.litestar.override {
+    python3Packages = pythonPackages;
+  });
+
   litestar-htmx = callPackage ../development/python-modules/litestar-htmx { };
 
   littleutils = callPackage ../development/python-modules/littleutils { };
