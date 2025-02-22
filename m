From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] pkgs/stdenv/darwin: link `llvm-readtapi` in stage 0
Date: Sat, 22 Feb 2025 14:09:21 +0000
Message-ID: <384254.patch.1b86a6d935f5@nixpkgs.nixlore.dev>
In-Reply-To: <384254@nixpkgs.nixlore.dev>
References: <384254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384254/commits/1b86a6d935f51e787f77d389a61ea232927f37f5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index ed03321ecf06..f2e16c9ff103 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -537,6 +537,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                         fi
                       done
                       ln -s ${bootstrapTools}/bin/dsymutil $out/bin/dsymutil
+                      ln -s ${bootstrapTools}/bin/llvm-readtapi $out/bin/llvm-readtapi
                       ln -s ${bootstrapTools}/lib/libLLVM* $out/lib
                     '';
                     passthru.isFromBootstrapFiles = true;
