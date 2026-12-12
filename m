From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pokemonsay: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:31:51 +0000
Message-ID: <601267.patch.90ed34d070c4@nixpkgs.nixlore.dev>
In-Reply-To: <601267@nixpkgs.nixlore.dev>
References: <601267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601267/commits/90ed34d070c4ef05dd434830b84dad8ec594ad66
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemonsay/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/po/pokemonsay/package.nix b/pkgs/by-name/po/pokemonsay/package.nix
index 93dd54527269..e5562b90826d 100644
--- a/pkgs/by-name/po/pokemonsay/package.nix
+++ b/pkgs/by-name/po/pokemonsay/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
   cowsay,
   coreutils,
   findutils,
@@ -18,6 +19,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-MHR9rr/dIQF0POLHAXgd2JaIPu+QqwFbDpwSWbSsWQA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of bin/pokemonsay and bin/pokemonthink
+  buildInputs = [ bashNonInteractive ];
+
   postPatch = ''
     substituteInPlace pokemonsay.sh \
       --replace-fail \
