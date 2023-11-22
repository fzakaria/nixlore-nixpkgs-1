From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform-providers: remove registry dependency
Date: Wed, 22 Nov 2023 02:59:02 +0000
Message-ID: <269106.patch.280f3a2e41fd@nixpkgs.nixlore.dev>
In-Reply-To: <269106@nixpkgs.nixlore.dev>
References: <269106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269106/commits/280f3a2e41fd714c826f92d9e95a44903e376a85
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-providers/default.nix   | 14 +++++++----
 .../terraform-providers/update-provider       | 25 ++++++++-----------
 2 files changed, 19 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 2454092e0051..53de20f5e24f 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -14,8 +14,8 @@ let
   #
   # Is designed to combine with the terraform.withPlugins implementation.
   mkProvider = lib.makeOverridable
-    ({ owner
-     , repo
+    ({ owner ? builtins.elemAt (lib.splitString "/" homepage) 3
+     , repo ? builtins.elemAt (lib.splitString "/" homepage) 4
      , rev
      , spdx ? "UNSET"
      , version ? lib.removePrefix "v" rev
@@ -25,10 +25,10 @@ let
      , proxyVendor ? false
      , mkProviderFetcher ? fetchFromGitHub
      , mkProviderGoModule ? buildGoModule
-       # "https://registry.terraform.io/providers/vancluever/acme"
+       # "https://github.com/vancluever/terraform-provider-acme"
      , homepage ? ""
        # "registry.terraform.io/vancluever/acme"
-     , provider-source-address ? lib.replaceStrings [ "https://registry" ".io/providers" ] [ "registry" ".io" ] homepage
+     , provider-source-address ? "registry.terraform.io/${owner}/${lib.removePrefix "terraform-provider-" repo}"
      , ...
      }@attrs:
       assert lib.stringLength provider-source-address > 0;
@@ -81,7 +81,11 @@ let
     {
       # github api seems to be broken, doesn't just fail to recognize the license, it's ignored entirely.
       checkly = automated-providers.checkly.override { spdx = "MIT"; };
-      gitlab = automated-providers.gitlab.override { mkProviderFetcher = fetchFromGitLab; owner = "gitlab-org"; };
+      gitlab = automated-providers.gitlab.override {
+        mkProviderFetcher = fetchFromGitLab;
+        owner = "gitlab-org";
+        provider-source-address = "registry.terraform.io/gitlabhq/gitlab";
+      };
       # actions update always fails but can't reproduce the failure.
       heroku = automated-providers.heroku.override { spdx = "MPL-2.0"; };
       # mkisofs needed to create ISOs holding cloud-init data and wrapped to terraform via deecb4c1aab780047d79978c636eeb879dd68630
diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
index 4d380a141b8f..65fd3c12b2cb 100755
--- a/pkgs/applications/networking/cluster/terraform-providers/update-provider
+++ b/pkgs/applications/networking/cluster/terraform-providers/update-provider
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash -p coreutils curl git jq moreutils nix nurl
+#! nix-shell -i bash -p coreutils curl git jq moreutils nix nurl rsstail dpkg
 # shellcheck shell=bash
 # vim: ft=sh
 #
@@ -100,10 +100,12 @@ echo_provider() {
 pushd "$(dirname "$0")" >/dev/null
 
 if [[ ${provider} =~ ^[^/]+/[^/]+$ ]]; then
-  homepage="https://registry.terraform.io/providers/${provider}"
+  owner=$(dirname "${provider}")
   provider=$(basename "${provider}")
+  homepage="https://github.com/${owner}/terraform-provider-${provider}"
   echo_provider "init"
   update_attr homepage "${homepage}"
+  update_attr rev "0"
   # create empty stings so nix-prefetch works
   update_attr hash ""
   update_attr vendorHash ""
@@ -112,13 +114,12 @@ fi
 
 homepage="$(read_attr homepage)"
 
-registry_response=$(curl -s "${homepage//providers/v1/providers}")
-
 old_rev="$(read_attr rev)"
-rev="$(jq -r '.tag' <<<"${registry_response}")"
+
+rev="$(rsstail -1 -l -N -n 1 -u "${homepage}/tags.atom" | tail -n 1 | cut -d'/' -f8)"
 if [[ ${force} != 1 ]]; then
-  if [[ ${old_rev} == "${rev}" ]]; then
-    echo_provider "already at version ${rev}"
+  if dpkg --compare-versions "${old_rev//v/}" "ge" "${rev//v/}"; then
+    echo_provider "not updating, ${old_rev} >= ${rev}"
     exit
   fi
   if [[ ${rev//v/} =~ [[:alpha:]] ]]; then
@@ -129,17 +130,11 @@ fi
 echo_provider "updating from ${old_rev} to ${rev}"
 update_attr rev "${rev}"
 
-provider_source_url="$(jq -r '.source' <<<"${registry_response}")"
-
-org="$(echo "${provider_source_url}" | cut -d '/' -f 4)"
-update_attr owner "${org}"
-repo="$(echo "${provider_source_url}" | cut -d '/' -f 5)"
-update_attr repo "${repo}"
-
 if [[ ${spdx} == 1 ]]; then
   old_spdx="$(read_attr spdx)"
   if [[ ${old_spdx} != null ]]; then
-    spdx="$(curl -L -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} "https://api.github.com/repos/${org}/${repo}/license" | jq -r '.license.spdx_id')"
+    homepage=${homepage//https:\/\/github.com\//}
+    spdx="$(curl -L -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} "https://api.github.com/repos/${homepage}/license" | jq -r '.license.spdx_id')"
     update_attr spdx "${spdx}"
   fi
 fi
