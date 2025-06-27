From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Remove unnecessary string-context check
Date: Fri, 27 Jun 2025 16:33:15 +0000
Message-ID: <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575/commits/394dc3fbd8c699433e874edd9172dcb04c76a7d1
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a1c96887b68c..bf4a25dcf30a 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -820,10 +820,7 @@ let
           };
           nixMeta = intersectAttrs preserveMetaFields meta;
           nixMetaJSON = builtins.toJSON nixMeta;
-          nixMetaJSONContext = builtins.getContext nixMetaJSON;
         in
-        assert assertMsg (nixMetaJSONContext == { })
-          "String context not allowed in nixMeta of ${attrs.name or (attrs.pname + "-" + attrs.version or "none")}: ${builtins.toJSON nixMetaJSONContext}";
         makeDerivationArgument (
           removeAttrs attrs [
             "meta"
