From: "Martin Schwaighofer" <3856390+mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.sigstore-protobuf-specs: do not auto-update this
Date: Fri, 09 May 2025 18:38:58 +0000
Message-ID: <405679.patch.2d61a6f2a6df@nixpkgs.nixlore.dev>
In-Reply-To: <405679@nixpkgs.nixlore.dev>
References: <405679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405679/commits/2d61a6f2a6df2c95550d27a203374f98362f2b6a
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since only sigstore depends on it, and it usually does not depend on the latest version,
the bulk update just ends up breaking sigstore.
---
 .../python-modules/sigstore-protobuf-specs/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix b/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
index 29b10ba1e85a..9e65def1d162 100644
--- a/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
+++ b/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
@@ -33,6 +33,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sigstore_protobuf_specs" ];
 
+  passthru.skipBulkUpdate = true;
+
   meta = with lib; {
     description = "Library for serializing and deserializing Sigstore messages";
     homepage = "https://pypi.org/project/sigstore-protobuf-specs/";
