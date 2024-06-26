From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: Document stability guarantee
Date: Wed, 26 Jun 2024 20:34:26 +0000
Message-ID: <322733.patch.a2e6a675d5cf@nixpkgs.nixlore.dev>
In-Reply-To: <322733@nixpkgs.nixlore.dev>
References: <322733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322733/commits/a2e6a675d5cf7af640b45a386995dd0a97e83271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be better, but this is a good start
---
 lib/README.md | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/README.md b/lib/README.md
index 1cf10670ecb2..6d328b68dd90 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -57,6 +57,17 @@ Don't have multiple changes in one PR, instead split it up into multiple ones.
 
 This keeps the conversation focused and has a higher chance of getting merged.
 
+### Ensure backwards compatibility
+
+`lib` is the effective standard library for Nix, both for Nixpkgs and third-parties.
+Because of that it's important to make sure that the interface isn't changed in a breaking way.
+
+The only exceptions are:
+- Breaking changes to interfaces that aren't in a release yet
+- Breaking changes that are unlikely to cause problems for users
+- Removal of functions that have been deprecated for at least one release
+- Breaking changes to functions/sub-libraries that are explicitly marked as experimental
+
 ### Name the interface appropriately
 
 When introducing new names to the interface, such as new function, or new function attributes,
