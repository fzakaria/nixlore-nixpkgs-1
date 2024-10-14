From: "Sean D Gillespie" <sean@mistersg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: fix cross build
Date: Mon, 14 Oct 2024 16:31:11 +0000
Message-ID: <348566.patch.052fedbc4195@nixpkgs.nixlore.dev>
In-Reply-To: <348566@nixpkgs.nixlore.dev>
References: <348566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348566/commits/052fedbc41958e33b86c7193aa420b3c355f918c
X-GitHub-Login: sgillespie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index ea270b3a7051..e9c464e59f34 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -216,7 +216,7 @@ let
           for makefile in $extMakefiles; do
             make -C "$(dirname "$makefile")" distclean
           done
-          find "$out/${finalAttrs.passthru.gemPath}" \( -name gem_make.out -o -name mkmf.log \) -delete
+          find "$out/${finalAttrs.passthru.gemPath}" \( -name gem_make.out -o -name mkmf.log -o -name exts.mk \) -delete
           # Bundler tries to create this directory
           mkdir -p $out/nix-support
           cat > $out/nix-support/setup-hook <<EOF
