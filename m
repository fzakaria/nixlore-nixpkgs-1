From: "nebunebu" <nebu.nebuchadnezzar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meteor-git: init at 0.22.0
Date: Sat, 17 Aug 2024 04:11:23 +0000
Message-ID: <335282.patch.b54552aa3fa5@nixpkgs.nixlore.dev>
In-Reply-To: <335282@nixpkgs.nixlore.dev>
References: <335282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335282/commits/b54552aa3fa533e8f1b92b9f23bc791352da0e43
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  2 +-
 pkgs/by-name/me/meteor-git/package.nix | 27 ++++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/me/meteor-git/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4be2c5c8a126..add8559d7e18 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14406,7 +14406,7 @@
   nebunebu = {
     email = "neb.nebuchadnezzar@gmail.com";
     github = "nebunebu";
-    githubId = "87451010";
+    githubId = 87451010;
     name = "nebu";
   };
   Necior = {
diff --git a/pkgs/by-name/me/meteor-git/package.nix b/pkgs/by-name/me/meteor-git/package.nix
new file mode 100644
index 000000000000..ed2580dd6b3e
--- /dev/null
+++ b/pkgs/by-name/me/meteor-git/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "meteor-git";
+  version = "0.22.0";
+
+  src = fetchFromGitHub {
+    owner = "stefanlogue";
+    repo = "meteor";
+    rev = "v${version}";
+    hash = "sha256-aY/gOKvcKtOnL4FI2SM339LU4HoWYCq0W9mK2GyMqso=";
+  };
+
+  vendorHash = "sha256-jKd/eJwp5SZvTrP3RN7xT7ibAB0PQondGR3RT+HQXIo=";
+
+  meta = {
+    description = "CLI tool for writing conventional commits";
+    mainProgram = "meteor";
+    homepage = "https://github.com/stefanlogue/meteor";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nebunebu ];
+  };
+}
