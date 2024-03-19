From: "Omar Polo" <op@omarpolo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] got: add openssh as input and fix path to the ssh(1) executable
Date: Tue, 19 Mar 2024 11:24:36 +0000
Message-ID: <297154.patch.ef301c36854d@nixpkgs.nixlore.dev>
In-Reply-To: <297154@nixpkgs.nixlore.dev>
References: <297154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297154/commits/ef301c36854dfa3b100b49eee89f7324ea090ba3
X-GitHub-Login: omar-polo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/got/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
index 2448e4ccffea..26bac22649e3 100644
--- a/pkgs/applications/version-management/got/default.nix
+++ b/pkgs/applications/version-management/got/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchurl
 , pkg-config
+, openssh
 , openssl
 , libbsd
 , libevent
@@ -38,7 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace configure --replace-fail 'xdarwin' 'xhomebrew'
   '';
 
-  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isDarwin [
+  env.NIX_CFLAGS_COMPILE = toString ( [
+    "-DGOT_DIAL_PATH_SSH=\"${openssh}/bin/ssh\""
+    "-DGOT_TAG_PATH_SSH_KEYGEN=\"${openssh}/bin/ssh-keygen\""
+  ] ++ lib.optionals stdenv.isDarwin [
     # error: conflicting types for 'strmode'
     "-DHAVE_STRMODE=1"
     # Undefined symbols for architecture arm64: "_bsd_getopt"
