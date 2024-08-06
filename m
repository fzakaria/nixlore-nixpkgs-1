From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python312Packages.gftools: add PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION
Date: Tue, 06 Aug 2024 07:03:58 +0000
Message-ID: <332648.patch.a00d70b07e9a@nixpkgs.nixlore.dev>
In-Reply-To: <332648@nixpkgs.nixlore.dev>
References: <332648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332648/commits/a00d70b07e9a0789254de21d27e0a7bafc9274a1
X-GitHub-Login: hzeller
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
