From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-annex: work around corrupted store paths of dependencies
Date: Mon, 18 Nov 2024 10:20:01 +0000
Message-ID: <356918.patch.a8360233eef3@nixpkgs.nixlore.dev>
In-Reply-To: <356918@nixpkgs.nixlore.dev>
References: <356918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356918/commits/a8360233eef32a5b716daa50938fdeb665bfddad
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 844e38f9e4fa..71eacac9d63b 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -445,6 +445,11 @@ self: super: ({
 
 } // lib.optionalAttrs pkgs.stdenv.hostPlatform.isx86_64 {  # x86_64-darwin
 
+  # Work around store corruption on one of our Hydra builders
+  # https://github.com/NixOS/nixpkgs/issues/356741
+  filepath-bytestring = triggerRebuild 1 super.filepath-bytestring;
+  magic = triggerRebuild 1 super.magic;
+
   # tests appear to be failing to link or something:
   # https://hydra.nixos.org/build/174540882/nixlog/9
   regex-rure = dontCheck super.regex-rure;
