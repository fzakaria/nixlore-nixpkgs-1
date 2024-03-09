From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] doc: add styleguide on use of `with` to CONTRIBUTING.md
Date: Sat, 09 Mar 2024 00:24:39 +0000
Message-ID: <294383.patch.aab7baf51919@nixpkgs.nixlore.dev>
In-Reply-To: <294383@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383/commits/aab7baf5191946be4f37d0f65d3da51fa0a33eef
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #292468
---
 CONTRIBUTING.md | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 115dd993ea62..f9bfe81bdbd4 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -740,3 +740,23 @@ Names of files and directories should be in lowercase, with dashes between words
 
   As an exception, an explicit conditional expression with null can be used when fixing a important bug without triggering a mass rebuild.
   If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.
+
+#### Use of `with`
+
+`with` is a somewhat controversial feature of nix syntax, it can reduce repition, but easily can make code unreadable or buggy if used carelessly.
+
+recommended uses:
+- `meta.maintainers = with lib.maintainers; [ ... ]`
+- for packages with **multiple** licenses: `meta.license = with lib.licenses; [ ... ]`
+
+acceptable uses:
+- `meta = with lib; { ... }`
+  this allows you to not have to write `lib` twice for `licenses` and `maintainers`, at the cost of nesting `with`.
+
+unaccaptable uses:
+- `with lib;` anywhere outside of `meta`
+- nested `with` anywhere outside of `meta`
+- `with` at the top of a file
+- `with` at the start of an expression that spans
+
+uses of `with` other than those listed here are left up to the discretion of PR reviewers.
