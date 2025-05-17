From: "Luke Bailey" <baileylu@tcd.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMix: use . instead of glob pattern for copying source
Date: Sat, 17 May 2025 23:35:03 +0000
Message-ID: <408195.patch.f1cb7effb5ff@nixpkgs.nixlore.dev>
In-Reply-To: <408195@nixpkgs.nixlore.dev>
References: <408195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408195/commits/f1cb7effb5ffa16cdcecc757a751ac628872dd35
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildMix currently uses $src/* when copying source files into $out.
However, this does not include important hidden files like
`.formatter.exs` which contains custom package formatters, for example.
---
 pkgs/development/beam-modules/build-mix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index dd2d3f7dea97..243028f16365 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -124,7 +124,7 @@ let
             # phoenix applications need the source of phoenix and phoenix_html to
             # build javascript and css assets.
             mkdir -p $out/src
-            cp -r $src/* "$out/src"
+            cp -r "$src/." "$out/src"
 
             runHook postInstall
           '';
