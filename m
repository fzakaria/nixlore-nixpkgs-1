From: "pwnwriter" <hey@pwnwriter.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kanha: init at 0.1.2
Date: Fri, 09 Aug 2024 16:32:56 +0000
Message-ID: <333493.patch.4e936c8316c6@nixpkgs.nixlore.dev>
In-Reply-To: <333493@nixpkgs.nixlore.dev>
References: <333493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333493/commits/4e936c8316c6e95430cb1641a8bca408fb7e1b39
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 12 +++++-----
 pkgs/by-name/ka/kanha/package.nix | 40 +++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ka/kanha/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index de88e3b112d2..5a28df2fe533 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16685,12 +16685,6 @@
     githubId = 23097564;
     name = "Nora Widdecke";
   };
-  pwoelfel = {
-    name = "Philipp Woelfel";
-    email = "philipp.woelfel@gmail.com";
-    github = "PhilippWoelfel";
-    githubId = 19400064;
-  };
   pwnwriter = {
     name = "Nabeen Tiwaree";
     email = "hey@pwnwriter.xyz";
@@ -16698,6 +16692,12 @@
     github = "pwnwriter";
     githubId = 90331517;
   };
+  pwoelfel = {
+    name = "Philipp Woelfel";
+    email = "philipp.woelfel@gmail.com";
+    github = "PhilippWoelfel";
+    githubId = 19400064;
+  };
   pyle = {
     name = "Adam Pyle";
     email = "adam@pyle.dev";
diff --git a/pkgs/by-name/ka/kanha/package.nix b/pkgs/by-name/ka/kanha/package.nix
new file mode 100644
index 000000000000..c3f713d0370d
--- /dev/null
+++ b/pkgs/by-name/ka/kanha/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  stdenv,
+  darwin,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kanha";
+  version = "0.1.2";
+
+  src = fetchCrate {
+    inherit version;
+    pname = "kanha";
+    hash = "sha256-ftTmYCkra3x/oDgGJ2WSf6yLeKXkwLJXhjuBdv7fVLY=";
+  };
+
+  cargoHash = "sha256-kjHLc+qWo5dB4qbdlIWzk/pjpghRaDcX/7kkjEM219c=";
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        Security
+        CoreFoundation
+        SystemConfiguration
+      ]
+    );
+
+  meta = {
+    description = "Web-app pentesting suite written in rust";
+    homepage = "https://github.com/pwnwriter/kanha";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pwnwriter ];
+    mainProgram = "kanha";
+  };
+}
