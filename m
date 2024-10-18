From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python312Packages.gftools: add PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION
Date: Fri, 18 Oct 2024 19:20:49 +0000
Message-ID: <349610.patch.a00d70b07e9a@nixpkgs.nixlore.dev>
In-Reply-To: <349610@nixpkgs.nixlore.dev>
References: <349610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349610/commits/a00d70b07e9a0789254de21d27e0a7bafc9274a1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gftools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index b75172ad5366..dbed4711f54f 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -114,6 +114,8 @@ buildPythonPackage rec {
       --replace-fail "'gftools" "'${placeholder "out"}t/bin/gftools"
   '';
 
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
   pythonRelaxDeps = [
     "protobuf"
     "pygit2"
