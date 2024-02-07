From: =?utf-8?q?K=C3=A1roly_S=C3=A1rdi?= <skver@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: fix hardcoded modules path
Date: Wed, 07 Feb 2024 12:31:01 +0000
Message-ID: <286985.patch.ad78ce77647e@nixpkgs.nixlore.dev>
In-Reply-To: <286985@nixpkgs.nixlore.dev>
References: <286985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286985/commits/ad78ce77647ebccfef86f44202efe7be9a671a24
X-GitHub-Login: sskver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 17875c415b14..783a20d3e6ea 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -250,6 +250,9 @@ stdenv.mkDerivation rec {
       substituteInPlace src/util/virpolkit.h \
         --replace '"/usr/bin/pkttyagent"' '"${if isLinux then polkit.bin else "/usr"}/bin/pkttyagent"'
 
+      substituteInPlace src/util/virpci.c \
+         --replace '/lib/modules' '${if isLinux then "/run/current-system/kernel-modules" else ""}/lib/modules'
+
       patchShebangs .
     ''
     + (lib.concatStringsSep "\n" (lib.mapAttrsToList patchBuilder overrides));
