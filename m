From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python313Packages.mlx: skip bulk update
Date: Mon, 27 Jan 2025 09:03:13 +0000
Message-ID: <377253.patch.ffd7840286a9@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/ffd7840286a9864a38cf8335c22e65742981ae73
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index aa765f0537a5..75f9d7bea255 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -52,6 +52,9 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
+  # updates the wrong fetcher rev attribute
+  passthru.skipBulkUpdate = true;
+
   env = {
     PYPI_RELEASE = version;
     # we can't use Metal compilation with Darwin SDK 11
