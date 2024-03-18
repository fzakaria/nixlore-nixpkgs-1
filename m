From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/strings: exclude question mark from derivation names
Date: Mon, 18 Mar 2024 21:55:11 +0000
Message-ID: <297042.patch.4cd876e9fac1@nixpkgs.nixlore.dev>
In-Reply-To: <297042@nixpkgs.nixlore.dev>
References: <297042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297042/commits/4cd876e9fac158f27e7edf04aa2c86fea3a76d36
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question mark is a shell metacharacter and may be interpretted by
the shell, and most of nixpkgs expects a derivation output to be safe to
use unquoted.

Realistically the likelihood that this will come up as a real issue is
minimal-to-none, but this strengthens the guarantee that nixpkgs stdenv
derivation store paths are safe unquoted.
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 68d930950662..e0bd6f5959af 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1010,7 +1010,7 @@ rec {
        => "-nix-store-2g75chlbpxlrqn15zlby2dfh8hr9qwbk-hello-2.10"
   */
   sanitizeDerivationName =
-  let okRegex = match "[[:alnum:]+_?=-][[:alnum:]+._?=-]*";
+  let okRegex = match "[[:alnum:]+_=-][[:alnum:]+._=-]*";
   in
   string:
   # First detect the common case of already valid strings, to speed those up
