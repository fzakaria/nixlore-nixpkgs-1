From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libcoap: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:11:22 +0000
Message-ID: <601301.patch.60c520fc8166@nixpkgs.nixlore.dev>
In-Reply-To: <601301@nixpkgs.nixlore.dev>
References: <601301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601301/commits/60c520fc8166b93f0320c562c59c429388d04e8e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcoap/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcoap/package.nix b/pkgs/by-name/li/libcoap/package.nix
index f6bfbbcc92d3..de6311246fb7 100644
--- a/pkgs/by-name/li/libcoap/package.nix
+++ b/pkgs/by-name/li/libcoap/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
     hash = "sha256-QPRyySqUu3ZYcuhoJ7g49di66ZhVqYJacDP3wJgDEtY=";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     automake
     autoconf
@@ -30,11 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     pkg-config
   ]
-  ++ lib.optional withTLS gnutls
   ++ lib.optionals withDocs [
     doxygen
     asciidoc
   ];
+  buildInputs = lib.optional withTLS gnutls;
   preConfigure = "./autogen.sh";
   configureFlags = [
     "--disable-shared"
