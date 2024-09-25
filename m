From: "Chris Montgomery" <chrismont@temple.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ddev: match upstream usage of git tag in ldflags version constants
Date: Wed, 25 Sep 2024 18:56:13 +0000
Message-ID: <344503.patch.29b307917204@nixpkgs.nixlore.dev>
In-Reply-To: <344503@nixpkgs.nixlore.dev>
References: <344503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344503/commits/29b307917204415cd6e54a743f23eecdf5213136
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses Git tags for these flags, as can be seen in its Makefile:

<https://github.com/ddev/ddev/blob/9c3de4966ba930045e79442299fa2a57e3f9ce4a/Makefile#L34-L61>

Since `src.rev` refers to the tag, it should be used when setting other values
based on the tag.

This minor discrepancy in the package expression likely went unnoticed for
a long time because it does not seem to have any detrimental effect on the
package's functionality.

However, the difference may affect other tools that integrate with DDEV and
expect a version string with a `v` prefix.

See
<https://github.com/php-perfect/ddev-intellij-plugin/issues/301#issuecomment-2045867793>
for further context.

Props to @freelock for identifying the issue.
---
 pkgs/by-name/dd/ddev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
index 353905fa0979..a32bf3043f34 100644
--- a/pkgs/by-name/dd/ddev/package.nix
+++ b/pkgs/by-name/dd/ddev/package.nix
@@ -27,8 +27,8 @@ buildGoModule rec {
 
   ldflags = [
     "-extldflags -static"
-    "-X github.com/ddev/ddev/pkg/versionconstants.DdevVersion=${version}"
-    "-X github.com/ddev/ddev/pkg/versionconstants.SegmentKey=${version}"
+    "-X github.com/ddev/ddev/pkg/versionconstants.DdevVersion=${src.rev}"
+    "-X github.com/ddev/ddev/pkg/versionconstants.SegmentKey=${src.rev}"
   ];
 
   # Tests need docker.
