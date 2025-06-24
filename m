From: "Rajwol Chapagain" <rajwolchapagain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.google-cloud-storage_2_19: init at 2.19.0
Date: Tue, 24 Jun 2025 16:27:40 +0000
Message-ID: <419611.patch.60bc1945da38@nixpkgs.nixlore.dev>
In-Reply-To: <419611@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611/commits/60bc1945da381a02e7c879a56a8f07d9ad6bb44f
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This specific version of google-cloud-storage is a required dependency of google-adk, which will be added in a later commit.
---
 pkgs/top-level/python-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86e143441417..7343979674d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5960,6 +5960,18 @@ self: super: with self; {
 
   google-cloud-storage = callPackage ../development/python-modules/google-cloud-storage { };
 
+  google-cloud-storage_2_19 = google-cloud-storage.overridePythonAttrs (old: rec {
+    version = "2.19.0";
+    src = pkgs.fetchFromGitHub {
+      owner = "googleapis";
+      repo = "python-storage";
+      rev = "v${version}";
+      hash = "sha256-8jYP8w+bawF3TnBS9D6eYIWP3DmVeiGRozwyIsUGgac=";
+    };
+
+    doCheck = false;
+  });
+
   google-cloud-tasks = callPackage ../development/python-modules/google-cloud-tasks { };
 
   google-cloud-testutils = callPackage ../development/python-modules/google-cloud-testutils { };
