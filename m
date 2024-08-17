From: "QuincePie" <flaky@quincepie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-git: use NIX_SSL_CERT_FILE as a fallback
Date: Sat, 17 Aug 2024 05:36:39 +0000
Message-ID: <335294.patch.124166f357a0@nixpkgs.nixlore.dev>
In-Reply-To: <335294@nixpkgs.nixlore.dev>
References: <335294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335294/commits/124166f357a045973b2f97b21190f65460a49b26
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if NIX_GIT_SSL_CAINFO is not set, utilize NIX_SSL_CERT_FILE which is set by the profile.
---
 pkgs/build-support/fetchgit/default.nix      | 2 +-
 pkgs/build-support/fetchgit/nix-prefetch-git | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 66bb3b7c09ff..e84ab3bf9e1c 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -97,7 +97,7 @@ stdenvNoCC.mkDerivation {
   GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
   impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ netrcImpureEnvVars ++ [
-    "GIT_PROXY_COMMAND" "NIX_GIT_SSL_CAINFO" "SOCKS_SERVER"
+    "GIT_PROXY_COMMAND" "NIX_GIT_SSL_CAINFO" "NIX_SSL_CERT_FILE" "SOCKS_SERVER"
   ];
 
 
diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 0f41cbd6a265..7341f73d1340 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -19,7 +19,7 @@ http_proxy=${http_proxy:-}
 
 # allow overwriting cacert's ca-bundle.crt with a custom one
 # this can be done by setting NIX_GIT_SSL_CAINFO and NIX_SSL_CERT_FILE environment variables for the nix-daemon
-GIT_SSL_CAINFO=${NIX_GIT_SSL_CAINFO:-$GIT_SSL_CAINFO}
+GIT_SSL_CAINFO=${NIX_GIT_SSL_CAINFO:-${NIX_SSL_CERT_FILE:-$GIT_SSL_CAINFO}}
 
 # populated by clone_user_rev()
 fullRev=
