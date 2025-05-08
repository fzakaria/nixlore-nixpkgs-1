From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rstcheckWithSphinx: init flavor with sphinx
Date: Thu, 08 May 2025 02:15:29 +0000
Message-ID: <405113.patch.20df1577c16f@nixpkgs.nixlore.dev>
In-Reply-To: <405113@nixpkgs.nixlore.dev>
References: <405113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405113/commits/20df1577c16f025219d866edd6add173bb272138
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful to get it cached and usable in downstream CI jobs.
---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8bf80e166da9..98db1754b3cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4362,6 +4362,10 @@ with pkgs;
 
   rstcheck = with python3Packages; toPythonApplication rstcheck;
 
+  rstcheckWithSphinx = rstcheck.overridePythonAttrs (oldAttrs: {
+    dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.sphinx;
+  });
+
   rtmpdump_gnutls = rtmpdump.override {
     gnutlsSupport = true;
     opensslSupport = false;
