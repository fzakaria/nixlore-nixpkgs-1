From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: allow wrapping extra prefs and policies by relative paths
Date: Fri, 11 Apr 2025 17:01:17 +0000
Message-ID: <397970.patch.12ee0234eed4@nixpkgs.nixlore.dev>
In-Reply-To: <397970@nixpkgs.nixlore.dev>
References: <397970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397970/commits/12ee0234eed44c6f7128545c2fdd49dea85444ed
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reflect it in `programs.firefox.autoConfigFiles`.
Related to #397907.
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index be43ccc85ad6..998353988030 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -516,7 +516,9 @@ let
           rm -f "$POL_PATH"
           cat ${policiesJson} >> "$POL_PATH"
 
-          extraPoliciesFiles=(${toString extraPoliciesFiles})
+          # Force relative paths to be added to the store,
+          # similar to nixos/modules/system/etc/etc.nix#L62-L63.
+          extraPoliciesFiles=(${toString (map (file: "${file}") extraPoliciesFiles)})
           for extraPoliciesFile in "''${extraPoliciesFiles[@]}"; do
             jq -s '.[0] * .[1]' $extraPoliciesFile "$POL_PATH" > .tmp.json
             mv .tmp.json "$POL_PATH"
@@ -533,7 +535,8 @@ let
           ${mozillaCfg}
           EOF
 
-          extraPrefsFiles=(${toString extraPrefsFiles})
+          # Same as with policies.
+          extraPrefsFiles=(${toString (map (file: "${file}") extraPrefsFiles)})
           for extraPrefsFile in "''${extraPrefsFiles[@]}"; do
             cat "$extraPrefsFile" >> "$libDir/mozilla.cfg"
           done
