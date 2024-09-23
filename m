From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xen: wrap the XSA descriptions inside <details>
Date: Mon, 23 Sep 2024 00:37:47 +0000
Message-ID: <343834.patch.7e9b44f203f4@nixpkgs.nixlore.dev>
In-Reply-To: <343834@nixpkgs.nixlore.dev>
References: <343834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343834/commits/7e9b44f203f4f9905532a9e65023d0d81d0c79ec
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will avoid cluttering the longDescription further if there are
multiple XSAs being applied. (this will be the case when XSA-462 is
applied to 4.19, which is already patched against 460 and 461)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../virtualization/xen/generic/default.nix         | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index fbbefa95d61d..f27e68acb296 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -691,10 +691,16 @@ stdenv.mkDerivation (finalAttrs: {
           # Finally, we write a notice explaining which vulnerabilities this Xen is NOT vulnerable to.
           # This will hopefully give users the peace of mind that their Xen is secure, without needing
           # to search the source code for the XSA patches.
-          + lib.strings.optionalString (writeAdvisoryDescription != [ ]) (
-            "\n\nThis Xen (${version}) has been patched against the following known security vulnerabilities:\n"
-            + lib.strings.removeSuffix "\n" (lib.strings.concatLines writeAdvisoryDescription)
-          );
+          + lib.strings.optionalString (writeAdvisoryDescription != [ ]) ''
+
+
+            <details>
+              <summary>This Xen (${version}) has been patched against the following known security vulnerabilities:</summary>
+
+            ${builtins.concatStringsSep "\n" writeAdvisoryDescription}
+
+            </details>
+          '';
 
         homepage = "https://xenproject.org/";
         downloadPage = "https://downloads.xenproject.org/release/xen/${version}/";
