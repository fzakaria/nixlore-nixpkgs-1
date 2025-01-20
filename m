From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hoogle: bump to unstable
Date: Mon, 20 Jan 2025 18:56:56 +0000
Message-ID: <375358.patch.590f2edddcdb@nixpkgs.nixlore.dev>
In-Reply-To: <375358@nixpkgs.nixlore.dev>
References: <375358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375358/commits/590f2edddcdb08020addfca4281fd43efc79f1a4
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 32c8b9917678..abaa7701b360 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2622,6 +2622,17 @@ self: super: {
   # https://github.com/phadej/crypt-sha512/issues/13
   crypt-sha512 = dontCheck super.crypt-sha512;
 
+  # Latest release depends on crypton-connection ==0.3.2 https://github.com/ndmitchell/hoogle/issues/435
+  hoogle = overrideSrc {
+    version = "unstable-2024-07-29";
+    src = pkgs.fetchFromGitHub {
+      owner = "ndmitchell";
+      repo = "hoogle";
+      rev = "8149c93c40a542bf8f098047e1acbc347fc9f4e6";
+      hash = "sha256-k3UdmTq8c+iNF8inKM+oWf/NgJqRgUSFS3YwRKVg8Mw=";
+    };
+  } super.hoogle;
+
   # Too strict upper bound on HTTP
   oeis = doJailbreak super.oeis;
 
