From: "Peter A." <ink.splatters@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] tectonic: fixed compilation issue
Date: Fri, 19 Jan 2024 00:10:01 +0000
Message-ID: <281912.patch.126399832273@nixpkgs.nixlore.dev>
In-Reply-To: <281912@nixpkgs.nixlore.dev>
References: <281912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281912/commits/1263998322734aef49a7a99431ac449bbc4ff798
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

implements workaround for: https://github.com/NixOS/nixpkgs/issues/166205

inspired by similar fix: https://github.com/NixOS/nixpkgs/pull/269340/commits/b6d4be13d055408c55651f45f1142aba0c26dd87

(cherry picked from commit 2049b08b3b9f1e4252c59fba728437068f7fe776)
---
 pkgs/tools/typesetting/tectonic/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
index 3c8713a4fe53..607e71cfbb44 100644
--- a/pkgs/tools/typesetting/tectonic/default.nix
+++ b/pkgs/tools/typesetting/tectonic/default.nix
@@ -30,6 +30,9 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ icu fontconfig harfbuzz openssl ]
     ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ ApplicationServices Cocoa Foundation ]);
 
+  # workaround for https://github.com/NixOS/nixpkgs/issues/166205
+  NIX_LDFLAGS = lib.optionalString (stdenv.cc.isClang && stdenv.cc.libcxx != null) " -l${stdenv.cc.libcxx.cxxabi.libName}";
+
   postInstall = lib.optionalString stdenv.isLinux ''
     substituteInPlace dist/appimage/tectonic.desktop \
       --replace Exec=tectonic Exec=$out/bin/tectonic
