From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] signing-party: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:48:51 +0000
Message-ID: <601199.patch.e7ed7e42d65d@nixpkgs.nixlore.dev>
In-Reply-To: <601199@nixpkgs.nixlore.dev>
References: <601199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601199/commits/e7ed7e42d65d46b457739fa05ea0308371ffbbb8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signing-party/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/si/signing-party/package.nix b/pkgs/by-name/si/signing-party/package.nix
index 185476a7fdf3..3b9fea012b4c 100644
--- a/pkgs/by-name/si/signing-party/package.nix
+++ b/pkgs/by-name/si/signing-party/package.nix
@@ -5,6 +5,7 @@
   autoconf,
   automake,
   makeWrapper,
+  bashNonInteractive,
   python3,
   perl,
   perlPackages,
@@ -69,14 +70,19 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace springgraph/Makefile --replace '$(DESTDIR)/usr' "$out"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # Perl is required for it's pod2man.
   # Python and Perl are required for patching the script interpreter paths.
   nativeBuildInputs = [
     autoconf
     automake
     makeWrapper
+    perl
   ];
   buildInputs = [
+    bashNonInteractive # Shebangs of gpg-mailkeys and gpgparticipants
     python3
     perl
     perlPackages.GnuPGInterface
