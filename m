From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: fix cross compilation
Date: Sat, 21 Dec 2024 05:20:13 +0000
Message-ID: <367009.patch.8cdcfb40a6a4@nixpkgs.nixlore.dev>
In-Reply-To: <367009@nixpkgs.nixlore.dev>
References: <367009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367009/commits/8cdcfb40a6a431bcf2edaa35e216643dd2ae0c12
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valgrind is a runtime dependency, so it needs to be in `buildInputs`.
---
 pkgs/by-name/fw/fwupd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 27a6c479d394..4bbe3eb3ad4c 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -177,7 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
       pkg-config
       gettext
       shared-mime-info
-      valgrind
       protobufc # for protoc
       wrapGAppsNoGuiHook
       vala
@@ -212,6 +211,7 @@ stdenv.mkDerivation (finalAttrs: {
       libcbor
       libqmi
       xz # for liblzma
+      valgrind
     ]
     ++ lib.optionals haveFlashrom [
       flashrom
