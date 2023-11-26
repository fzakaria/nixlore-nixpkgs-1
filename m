From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildRubyGem: do not patch shebangs in non-existent directory
Date: Sun, 26 Nov 2023 19:37:11 +0000
Message-ID: <270242.patch.aa8b17baf324@nixpkgs.nixlore.dev>
In-Reply-To: <270242@nixpkgs.nixlore.dev>
References: <270242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270242/commits/aa8b17baf32467031e2265cf57be77f852d8af1b
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 2ddbcffd18de..2e280364cfcc 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -258,7 +258,9 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
   # store.
   fixupPhase = attrs.fixupPhase or ''
     runHook preFixup
-    patchShebangs --update --host $out/${ruby.gemPath}/bin
+    if [[ -d $out/${ruby.gemPath}/bin ]]; then
+      patchShebangs --update --host $out/${ruby.gemPath}/bin
+    fi
     runHook postFixup
   '';
 
