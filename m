From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.25.0 -> 2.25.1
Date: Wed, 29 May 2024 08:07:28 +0000
Message-ID: <314489.c2136799130@nixpkgs.nixlore.dev>
In-Reply-To: <314489@nixpkgs.nixlore.dev>
References: <314489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314489#issuecomment-2136799130
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mh, I'd rather open a PR that makes sure that the script runs with the next update. I don't know what needs to be done for this.

Yes, this would be ideal.

Just looked in to the code and it looks to me that we might have our `updateScript` wired incorrectly. 

This patch might help:
```
diff --git a/pkgs/servers/geospatial/geoserver/default.nix b/pkgs/servers/geospatial/geoserver/default.nix
index be4794d3db76..3ccdd5edc432 100644
--- a/pkgs/servers/geospatial/geoserver/default.nix
+++ b/pkgs/servers/geospatial/geoserver/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: rec {
           '';
         });
       tests.geoserver = nixosTests.geoserver;
-      passthru.updateScript = ./update.sh;
+      updateScript = ./update.sh;
     };

   meta = with lib; {
```
