From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ruby: remove dead code
Date: Sat, 17 Feb 2024 21:38:19 +0000
Message-ID: <289621.patch.8a472ac673fd@nixpkgs.nixlore.dev>
In-Reply-To: <289621@nixpkgs.nixlore.dev>
References: <289621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289621/commits/8a472ac673fd83fcc55e1b0250ebbb42dde37f90
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/ruby/default.nix | 11 ++-------
 .../ruby/do-not-regenerate-revision.h.patch   | 23 -------------------
 2 files changed, 2 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/interpreters/ruby/do-not-regenerate-revision.h.patch

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index c14cb4648e35..c40949d82272 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -100,18 +100,11 @@ let
         # make: *** [uncommon.mk:373: do-install-all] Error 1
         enableParallelInstalling = false;
 
-        patches = op (lib.versionOlder ver.majMin "3.1") ./do-not-regenerate-revision.h.patch
-          ++ op useBaseRuby (
+        patches =
+          op useBaseRuby (
             if atLeast32 then ./do-not-update-gems-baseruby-3.2.patch
             else ./do-not-update-gems-baseruby.patch
           )
-          ++ ops (ver.majMin == "3.0") [
-            # Ruby 3.0 adds `-fdeclspec` to $CC instead of $CFLAGS. Fixed in later versions.
-            (fetchpatch {
-              url = "https://github.com/ruby/ruby/commit/0acc05caf7518cd0d63ab02bfa036455add02346.patch";
-              hash = "sha256-43hI9L6bXfeujgmgKFVmiWhg7OXvshPCCtQ4TxqK1zk=";
-            })
-         ]
           ++ ops atLeast31 [
             # When using a baseruby, ruby always sets "libdir" to the build
             # directory, which nix rejects due to a reference in to /build/ in
diff --git a/pkgs/development/interpreters/ruby/do-not-regenerate-revision.h.patch b/pkgs/development/interpreters/ruby/do-not-regenerate-revision.h.patch
deleted file mode 100644
index ddeb368ee8ae..000000000000
--- a/pkgs/development/interpreters/ruby/do-not-regenerate-revision.h.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-Do not regenerate revision.h
-
-Ruby's makefile compares the shipped version with the git revision to regenerate
-revision.h [1], but since we don't include git in buildInputs, this comparison
-fails and it can't find $(REVISION_H).
-
-[1] https://github.com/ruby/ruby/commit/97a5af62a318fcd93a4e5e4428d576c0280ddbae
-
-diff -Naur ruby.old/defs/gmake.mk ruby.new/defs/gmake.mk
---- ruby.old/defs/gmake.mk
-+++ ruby.new/defs/gmake.mk
-@@ -325,11 +325,9 @@
- 
- REVISION_IN_HEADER := $(shell sed -n 's/^\#define RUBY_FULL_REVISION "\(.*\)"/\1/p' $(srcdir)/revision.h 2>/dev/null)
- REVISION_LATEST := $(shell $(CHDIR) $(srcdir) && git log -1 --format=%H 2>/dev/null)
--ifneq ($(REVISION_IN_HEADER),$(REVISION_LATEST))
- # GNU make treat the target as unmodified when its dependents get
- # updated but it is not updated, while others may not.
- $(srcdir)/revision.h: $(REVISION_H)
--endif
- 
- # Query on the generated rdoc
- #
