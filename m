From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] pkgs/top-level/release-outpaths.nix: omit attrnames which fail with "unsupported"
Date: Fri, 15 Dec 2023 13:40:11 +0000
Message-ID: <274464.patch.56dc72aa2876@nixpkgs.nixlore.dev>
In-Reply-To: <274464@nixpkgs.nixlore.dev>
References: <274464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274464/commits/56dc72aa287624c6f8fa242cc88e3224ef2465a8
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have packages that use `meta.platforms = []` as a sort of synonym
for `broken = true`.  Without this commit, the attrnames for those
jobs will end up in the list of attrnames which are expected to
build, even though they are not expected to build.
---
 pkgs/top-level/release-outpaths.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
index 3521056f87e7..5c433fa542e0 100644
--- a/pkgs/top-level/release-outpaths.nix
+++ b/pkgs/top-level/release-outpaths.nix
@@ -50,6 +50,8 @@ let
             # hydra does not build unfree packages, so tons of them are broken yet not marked meta.broken.
             else if !includeBroken && builtins.elem reason [ "broken" "unfree" ]
             then throw "broken"
+            else if builtins.elem reason [ "unsupported" ]
+            then throw "unsupported"
             else true;
 
           inHydra = true;
