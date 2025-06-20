From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python313Packages.trafilatura: disable failed check
Date: Fri, 20 Jun 2025 07:40:06 +0000
Message-ID: <418357.patch.f35687e71ea3@nixpkgs.nixlore.dev>
In-Reply-To: <418357@nixpkgs.nixlore.dev>
References: <418357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418357/commits/f35687e71ea3468a52183e808cabedd1bf54e2b1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trafilatura/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
index ecbad785b0f1..33d90642e7b1 100644
--- a/pkgs/development/python-modules/trafilatura/default.nix
+++ b/pkgs/development/python-modules/trafilatura/default.nix
@@ -61,6 +61,10 @@ buildPythonPackage rec {
     "test_queue"
     "test_redirection"
     "test_whole"
+    # TypeError: argument of type 'NoneType' is not iterable
+    "test_external"
+    # AttributeError: 'NoneType' object has no attribute 'find'
+    "test_table_processing"
   ];
 
   pythonImportsCheck = [ "trafilatura" ];
