From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildGoModule: do not emit broken position-independent executables
Date: Sun, 29 Jun 2025 14:10:57 +0000
Message-ID: <421003.patch.5a6452951f35@nixpkgs.nixlore.dev>
In-Reply-To: <421003@nixpkgs.nixlore.dev>
References: <421003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421003/commits/5a6452951f350b3e95469b67f310eb90c2417e4f
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless cgo is enabled, the Go compiler uses a custom linker. PIEs built by this
linker always use the dynamic loader, which defaults to the FHS path. Disable
position-independent executables when static linkage is desired so that the
output is actually statically linked. In addition try to specify the correct
dynamic loader in the other cases.
---
 pkgs/build-support/go/module.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 9b692b4f6dec..7e551dcaaedd 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -99,6 +99,9 @@ lib.extendMkDerivation {
 
             inherit (finalAttrs) src modRoot goSum;
 
+            # The Go linker does not support static PIE.
+            hardeningDisable = lib.optionals (!stdenv.hostPlatform.isStatic) [ "pie" ];
+
             # The following inheritance behavior is not trivial to expect, and some may
             # argue it's not ideal. Changing it may break vendor hashes in Nixpkgs and
             # out in the wild. In anycase, it's documented in:
@@ -273,6 +276,7 @@ lib.extendMkDerivation {
             # this will respect the `hardening{Disable,Enable}` flags if set
             if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
               export GOFLAGS="-buildmode=pie $GOFLAGS"
+              export ldflags="-I $(cat $NIX_CC/nix-support/dynamic-linker) $ldflags"
             fi
 
             runHook postConfigure
