From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] khal: fix build
Date: Sat, 08 Feb 2025 13:14:56 +0000
Message-ID: <380358.patch.40fed6c8b033@nixpkgs.nixlore.dev>
In-Reply-To: <380358@nixpkgs.nixlore.dev>
References: <380358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380358/commits/40fed6c8b033ff4d231af851902e77ae223a2142
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sphinx 8.x, introduced to nixpkgs in
0708c34ad7dc59517fcb47da86c088c55c6301e9, removed a very old and
long-deprecated way of defining intersphinx_mappings[1]. khal imports and
defines intersphinx_mappings in that old way[2], but doesn't use
intersphinx anywhere, as far as I managed to notice. So I just delete
the lines containing intersphinx. There is also an upstream issue[3].

[1]: https://www.sphinx-doc.org/en/master/changes/8.0.html#incompatible-changes
[2]: https://github.com/pimutils/khal/blob/a0e3fd1cd193e5d3b2eb3b81e99e0818f1f26d2a/doc/source/conf.py#L312
[3]: https://github.com/pimutils/khal/issues/1356
---
 pkgs/by-name/kh/khal/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
index b4151a9c5095..4c1e6b933d18 100644
--- a/pkgs/by-name/kh/khal/package.nix
+++ b/pkgs/by-name/kh/khal/package.nix
@@ -41,6 +41,10 @@ python.pkgs.buildPythonApplication rec {
     hash = "sha256-YP2kQ/qXPDwvFvlHf+A2Ymvk49dmt5tAnTaOhrOV92M=";
   };
 
+  postPatch = ''
+    sed -i /intersphinx/d doc/source/conf.py
+  '';
+
   build-system = with python.pkgs; [
     setuptools
     setuptools-scm
