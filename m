From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.html-sanitizer: add patch for CVE-2024-34078
Date: Mon, 22 Jul 2024 20:15:14 +0000
Message-ID: <329231.patch.faa5646d6056@nixpkgs.nixlore.dev>
In-Reply-To: <329231@nixpkgs.nixlore.dev>
References: <329231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329231/commits/faa5646d6056d9e8143532b3bbb803f9c5c7136a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/html-sanitizer/default.nix          | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/html-sanitizer/default.nix b/pkgs/development/python-modules/html-sanitizer/default.nix
index 5db9e10b2679..c8e2a6af19ed 100644
--- a/pkgs/development/python-modules/html-sanitizer/default.nix
+++ b/pkgs/development/python-modules/html-sanitizer/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   hatchling,
   lxml,
   beautifulsoup4,
@@ -23,6 +24,15 @@ buildPythonPackage rec {
     hash = "sha256-NWJLD70783Ie6efyCvGopxMIlP3rLz0uM/D1rLQwBXE=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-34078.patch";
+      url = "https://github.com/matthiask/html-sanitizer/commit/48db42fc5143d0140c32d929c46b802f96913550.patch";
+      excludes = ["CHANGELOG.rst"];
+      hash = "sha256-VowhomgPsBKSMdJwKvZjL0+rGjkTWobpWQeEHGLNp2M=";
+    })
+  ];
+
   nativeBuildInputs = [ hatchling ];
 
   propagatedBuildInputs = [
