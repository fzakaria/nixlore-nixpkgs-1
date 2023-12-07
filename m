From: "Wojciech Kordalski" <wkordalski@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lapce: fix derivation so that Lapce detects its version correctly
Date: Thu, 07 Dec 2023 22:28:52 +0000
Message-ID: <272782.patch.aecf87df1c07@nixpkgs.nixlore.dev>
In-Reply-To: <272782@nixpkgs.nixlore.dev>
References: <272782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272782/commits/aecf87df1c074249329b2753891ad45c4d19d9d0
X-GitHub-Login: wkordalski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build process of Lapce detects Lapce version
being built by reading `RELEASE_TAG_NAME`
environment variable.

It is then used, e.g., to download proper version
of `lapce-proxy` during remote development.

This commit sets this environment variable in
Lapce derivation.

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/applications/editors/lapce/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
index 6b955bdb180b..e65d557fac83 100644
--- a/pkgs/applications/editors/lapce/default.nix
+++ b/pkgs/applications/editors/lapce/default.nix
@@ -97,6 +97,9 @@ rustPlatform.buildRustPackage rec {
   # Get openssl-sys to use pkg-config
   OPENSSL_NO_VENDOR = 1;
 
+  # This variable is read by build script, so that Lapce editor knows its version
+  env.RELEASE_TAG_NAME = "v${version}";
+
   buildInputs = [
     glib
     gtk3
