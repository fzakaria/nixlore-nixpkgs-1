From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] awscli2: make it build with darwin sandbox
Date: Sun, 19 Jan 2025 09:00:27 +0000
Message-ID: <374982.patch.a7bb9745cb0f@nixpkgs.nixlore.dev>
In-Reply-To: <374982@nixpkgs.nixlore.dev>
References: <374982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374982/commits/a7bb9745cb0f543331c6b9b13c299e93510ea651
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 24064b1668e1..a835aa5684e6 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -146,6 +146,9 @@ py.pkgs.buildPythonApplication rec {
     rm $out/nix-support/propagated-build-inputs
   '';
 
+  # tests/unit/customizations/sso/test_utils.py uses sockets
+  __darwinAllowLocalNetworking = true;
+
   pytestFlagsArray = [
     "-Wignore::DeprecationWarning"
   ];
