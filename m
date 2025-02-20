From: "Hollow Man" <hollowman@opensuse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdbook-pdf-outline: 0.1.4 -> 0.1.6
Date: Thu, 20 Feb 2025 11:37:17 +0000
Message-ID: <383630.patch.9bef4ab40ebf@nixpkgs.nixlore.dev>
In-Reply-To: <383630@nixpkgs.nixlore.dev>
References: <383630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383630/commits/9bef4ab40ebf4d2e65d182ff20c2c7aa2b6e38bf
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Define `pname` separately for `mdbook-pdf-outline`: `mdbook_pdf_outline`
due to PyPI tarball name change. Reference:

- https://pypi.org/project/mdbook-pdf-outline/0.1.4/#files
- https://pypi.org/project/mdbook-pdf-outline/0.1.6/#files

Signed-off-by: Hollow Man <hollowman@opensuse.org>
---
 pkgs/by-name/md/mdbook-pdf-outline/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-pdf-outline/package.nix b/pkgs/by-name/md/mdbook-pdf-outline/package.nix
index 1a5478582b38..3a15e9e04fc9 100644
--- a/pkgs/by-name/md/mdbook-pdf-outline/package.nix
+++ b/pkgs/by-name/md/mdbook-pdf-outline/package.nix
@@ -6,12 +6,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mdbook-pdf-outline";
-  version = "0.1.4";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-STi+54iT+5+Xi0IzGXv2dxVS91+T6fjg3xmbJjekpPE=";
+    inherit version;
+    pname = "mdbook_pdf_outline";
+    hash = "sha256-GPTDlgYpfPtcq+rJCjxgexfViYiqHoVZ8iQkyWXNogw=";
   };
 
   nativeBuildInputs = [
