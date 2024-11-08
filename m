From: "DrymarchonShaun" <40149778+DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arma3-unix-launcher: replace curlpp.src with srcOnly curlpp to ensure patches are applied
Date: Fri, 08 Nov 2024 06:52:43 +0000
Message-ID: <354414.patch.658962527301@nixpkgs.nixlore.dev>
In-Reply-To: <354414@nixpkgs.nixlore.dev>
References: <354414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354414/commits/6589625273010658818a00876012d3963dd27f63
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arma3-unix-launcher/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
index 104293c9be56..0a9a933c1c86 100644
--- a/pkgs/by-name/ar/arma3-unix-launcher/package.nix
+++ b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
@@ -5,6 +5,7 @@
   curl,
   curlpp,
   doctest,
+  srcOnly,
   fetchFromGitHub,
   fetchurl,
   fmt,
@@ -36,8 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
         rev = "45664c4e9f05ff287731a9ff8b724d0c89fb6e77";
         hash = "sha256-qLD9zD6hbItDn6ZHHWBXrAWhySvqcs40xA5+C/5Fkhw=";
       };
-      curlpp_src = curlpp.src;
       doctest_src = doctest;
+      curlpp_src = srcOnly curlpp;
       fmt_src = fmt;
       nlohmann_json_src = nlohmann_json;
       pugixml_src = fetchFromGitHub {
