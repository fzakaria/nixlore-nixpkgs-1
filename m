From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox: don't keep profiled builds on hydra
Date: Wed, 24 Jan 2024 19:59:54 +0000
Message-ID: <283585.patch.1c2e3044d3a4@nixpkgs.nixlore.dev>
In-Reply-To: <283585@nixpkgs.nixlore.dev>
References: <283585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283585/commits/1c2e3044d3a42826d8439dacc13abd6d3dd3b4ed
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index af03ed3080c6..314a1a515924 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -210,11 +210,15 @@ let
   # if profileGen is true, profdata is ignored.
   mkFirefox = profileGen: profdata: let
     suffix = if profileGen then "-profiled" else "";
+    meta' = meta // (lib.optionalAttrs profileGen {
+      hydraPlatforms = [];
+    });
   in buildStdenv.mkDerivation {
     pname = "${pname}-unwrapped${suffix}";
     version = packageVersion;
+    meta = meta';
 
-    inherit src unpackPhase meta;
+    inherit src unpackPhase;
 
     outputs = [
       "out"
