From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libidn2: preserve meta information in non-bootstrap version
Date: Mon, 04 Mar 2024 23:50:41 +0000
Message-ID: <293347.patch.99628aa20617@nixpkgs.nixlore.dev>
In-Reply-To: <293347@nixpkgs.nixlore.dev>
References: <293347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293347/commits/99628aa20617c739c6134c3eff96b0a8d3ad2a18
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently, this is lost, resulting in both lib.getExe being wrong and
missing package information on e.g. search.nixos.org.
---
 pkgs/development/libraries/libidn2/no-bootstrap-reference.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix b/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
index e5922073437d..216beb5c48bd 100644
--- a/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
+++ b/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
@@ -8,6 +8,7 @@ runCommandLocal
     passthru = {
       inherit (libidn2) out info devdoc; # no need to touch these store paths
     };
+    inherit (libidn2) meta;
   }
   ''
     cp -r '${libidn2.bin}' "$bin"
