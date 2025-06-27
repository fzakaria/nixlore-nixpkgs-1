From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update cross-compilation.chapter.md
Date: Fri, 27 Jun 2025 14:44:45 +0000
Message-ID: <420549.patch.33c6f1b31d65@nixpkgs.nixlore.dev>
In-Reply-To: <420549@nixpkgs.nixlore.dev>
References: <420549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420549/commits/33c6f1b31d656fb42f61ae855a174a5a8f845546
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would assume that every dependency of a  (foo, bar, baz)  type build is always built with the triple  ( *foo*, <host>, <target>)
---
 doc/stdenv/cross-compilation.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index e115d9d103ae..e534bbf4d1ee 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -108,7 +108,7 @@ Only nine dependency types matter in practice:
 
 Let's use `g++` as an example to make this table clearer.  `g++` is a C++ compiler written in C.  Suppose we are building `g++` with a `(build, host, target)` platform triple of `(foo, bar, baz)`.  This means we are using a `foo`-machine to build a copy of `g++` which will run on a `bar`-machine and emit binaries for the `baz`-machine.
 
-* `g++` links against the host platform's `glibc` C library, which is a "host→ *" dependency with a triple of `(bar, bar, *)`.  Since it is a library, not a compiler, it has no "target".
+* `g++` links against the host platform's `glibc` C library, which is a "host→ *" dependency with a triple of `(foo, bar, *)`.  Since it is a library, not a compiler, it has no "target".
 
 * Since `g++` is written in C, the `gcc` compiler used to compile it is a "build→ host" dependency of `g++` with a triple of `(foo, foo, bar)`.  This compiler runs on the build platform and emits code for the host platform.
 
