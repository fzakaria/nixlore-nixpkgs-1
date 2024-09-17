From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.python-calamine: add missing dependency libiconv
Date: Tue, 17 Sep 2024 15:07:14 +0000
Message-ID: <342563.patch.e1dbddf2bbb6@nixpkgs.nixlore.dev>
In-Reply-To: <342563@nixpkgs.nixlore.dev>
References: <342563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342563/commits/e1dbddf2bbb6a902790cc1bbf519454abf5c467a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-calamine/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-calamine/default.nix b/pkgs/development/python-modules/python-calamine/default.nix
index 86b49cb39921..ba4eb23badbd 100644
--- a/pkgs/development/python-modules/python-calamine/default.nix
+++ b/pkgs/development/python-modules/python-calamine/default.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   rustPlatform,
 
+  # buildInputs
+  libiconv,
+
   # build-system
   cargo,
   poetry-core,
@@ -39,6 +42,8 @@ buildPythonPackage rec {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
+  buildInputs = [ libiconv ];
+
   build-system = [
     cargo
     poetry-core
