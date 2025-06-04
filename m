From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prowlarr: fetch major versions in update script
Date: Wed, 04 Jun 2025 13:22:54 +0000
Message-ID: <413906.patch.922878e11de6@nixpkgs.nixlore.dev>
In-Reply-To: <413906@nixpkgs.nixlore.dev>
References: <413906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413906/commits/922878e11de6629167a0fff68953697159404335
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bogdan <mynameisbogdan@users.noreply.github.com>
---
 pkgs/by-name/pr/prowlarr/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prowlarr/update.py b/pkgs/by-name/pr/prowlarr/update.py
index 8deaefeb0a1f..aeee96d2c280 100644
--- a/pkgs/by-name/pr/prowlarr/update.py
+++ b/pkgs/by-name/pr/prowlarr/update.py
@@ -74,7 +74,7 @@ new_version = old_version
 # https://github.com/Prowlarr/Prowlarr/blob/7d813ef97a01af0f36a2beaec32e9cd854fc67f3/src/NzbDrone.Core/Update/UpdatePackageProvider.cs
 # https://github.com/Prowlarr/Prowlarr/blob/7d813ef97a01af0f36a2beaec32e9cd854fc67f3/src/NzbDrone.Common/Cloud/ProwlarrCloudRequestBuilder.cs
 version_update = requests.get(
-    f"https://prowlarr.servarr.com/v1/update/master?version={old_version}",
+    f"https://prowlarr.servarr.com/v1/update/master?version={old_version}&includeMajorVersion=true",
 ).json()
 if version_update["available"]:
     new_version = version_update["updatePackage"]["version"]
