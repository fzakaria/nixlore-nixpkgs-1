From: "bricked" <git@bricked.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildMozillaMach: add release passthru
Date: Sun, 06 Jul 2025 14:18:46 +0000
Message-ID: <422944.patch.f88fba39da3b@nixpkgs.nixlore.dev>
In-Reply-To: <422944@nixpkgs.nixlore.dev>
References: <422944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422944/commits/f88fba39da3b73951e81b38fa5926a8d209b8932
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `version` parameter of buildMozillaMach as passthru attribute
`release`, because the `version` attribute is already occupied by
`packageVersion`. This is done so the upstream Firefox version can be used
in modules outside of Nixpkgs. See
https://github.com/nix-community/home-manager/pull/6784.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index b51cc38cbc0d..a3dddb599353 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -706,6 +706,7 @@ buildStdenv.mkDerivation {
     inherit gtk3;
     inherit wasiSysRoot;
     version = packageVersion;
+    release = version;
   } // extraPassthru;
 
   hardeningDisable = [ "format" ]; # -Werror=format-security
