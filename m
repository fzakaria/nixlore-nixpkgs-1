From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.mvc-updates: jailbreak and patch
Date: Mon, 14 Apr 2025 19:13:16 +0000
Message-ID: <398644.patch.06bdf84cd548@nixpkgs.nixlore.dev>
In-Reply-To: <398644@nixpkgs.nixlore.dev>
References: <398644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398644/commits/06bdf84cd548ff2248f6527d342a6176aec48619
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index de31a5a203d4..979c0d622599 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -879,6 +879,16 @@ self: super:
   # "base" dependency.
   haddock-cheatsheet = doJailbreak super.haddock-cheatsheet;
 
+  # https://github.com/Gabriella439/Haskell-MVC-Updates-Library/pull/1
+  mvc-updates = appendPatches [
+    (pkgs.fetchpatch {
+      name = "rename-pretraverse.patch";
+      url = "https://github.com/Gabriella439/Haskell-MVC-Updates-Library/commit/47b31202b761439947ffbc89ec1c6854c1520819.patch";
+      sha256 = "sha256-a6k3lWtXNYUIjWXR+vRAHz2bANq/2eM0F5FLL8Qt2lA=";
+      includes = [ "src/MVC/Updates.hs" ];
+    })
+  ] (doJailbreak super.mvc-updates);
+
   # Too strict bounds on bytestring < 0.12
   # https://github.com/Gabriella439/Haskell-Pipes-HTTP-Library/issues/18
   pipes-http = doJailbreak super.pipes-http;
