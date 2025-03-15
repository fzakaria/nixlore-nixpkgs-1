From: "Yang, Bo" <yang-bo@yang-bo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix[cockpit]: substitute absolute path of /bin/bash to bash
Date: Sat, 15 Mar 2025 22:07:58 +0000
Message-ID: <390231.patch.ad14905d91af@nixpkgs.nixlore.dev>
In-Reply-To: <390231@nixpkgs.nixlore.dev>
References: <390231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390231/commits/ad14905d91afab03da1b6161f759e57441910e56
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/cockpit-project/cockpit/blob/555775c1047c8a2b076abf512d304b33b4acaa4c/src/ws/cockpit-desktop.in#L155
---
 pkgs/by-name/co/cockpit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index c7932f23e6c8..a5a4baf1c97d 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -122,7 +122,9 @@ stdenv.mkDerivation (finalAttrs: {
       # some files substituteInPlace report as missing and it's safe to ignore them
       substituteInPlace "$(realpath "$f")" \
         --replace-quiet '"/usr/bin/' '"' \
-        --replace-quiet '"/bin/' '"' || true
+        --replace-quiet '"/bin/' '"' \
+        --replace-quiet ' /bin/' ' ' \
+        || true
     done
 
     substituteInPlace src/common/Makefile-common.am \
