From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.guestfs: mark broken
Date: Tue, 13 May 2025 00:16:22 +0000
Message-ID: <406620.patch.8f60e7ea6f0a@nixpkgs.nixlore.dev>
In-Reply-To: <406620@nixpkgs.nixlore.dev>
References: <406620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406620/commits/8f60e7ea6f0a7d241651d8d6ac4d3bfd40852fd5
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it implictly calls a function that shouldn't be called implictly after 3.12.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/development/python-modules/guestfs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/guestfs/default.nix b/pkgs/development/python-modules/guestfs/default.nix
index fd236d63c444..020809959b5f 100644
--- a/pkgs/development/python-modules/guestfs/default.nix
+++ b/pkgs/development/python-modules/guestfs/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pythonAtLeast,
   buildPythonPackage,
   fetchurl,
   libguestfs,
@@ -11,6 +12,10 @@ buildPythonPackage rec {
   version = "1.40.2";
   format = "setuptools";
 
+  # FIXME: "error: implicit declaration of function 'PyEval_ThreadsInitialized'"
+  # https://bugzilla.redhat.com/show_bug.cgi?id=2343777
+  disabled = pythonAtLeast "3.13";
+
   src = fetchurl {
     url = "http://download.libguestfs.org/python/guestfs-${version}.tar.gz";
     hash = "sha256-GCKwkhrIXPz0hPrwe3YrhlEr6TuDYQivDzpMlZ+CAzI=";
