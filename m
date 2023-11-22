From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nvidiaPackages.(settings|persistened): add fallback cdn
Date: Wed, 22 Nov 2023 19:13:44 +0000
Message-ID: <269262.patch.9c24e11f3a9c@nixpkgs.nixlore.dev>
In-Reply-To: <269262@nixpkgs.nixlore.dev>
References: <269262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269262/commits/9c24e11f3a9c2eed56792e6288b7feabce265fe1
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index e1b6b15f8fe6..c8957d6193a5 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -33,6 +33,7 @@
 , pkgs
 , pkgsi686Linux
 , fetchurl
+, fetchzip
 , kernel ? null
 , perl
 , nukeReferences
@@ -177,6 +178,22 @@ let
     disallowedReferences = optionals (!libsOnly) [ kernel.dev ];
 
     passthru =
+      let
+        fetchFromGithubOrNvidia = { owner, repo, rev, ... }@args:
+          let
+            args' = builtins.removeAttrs args [ "owner" "repo" "rev" ];
+            baseUrl = "https://github.com/${owner}/${repo}";
+          in
+          fetchzip (args' // {
+            urls = [
+              "${baseUrl}/archive/${rev}.tar.gz"
+              "https://download.nvidia.com/XFree86/${repo}/${repo}-${rev}.tar.bz2"
+            ];
+            # github and nvidia use different compression algorithms,
+            #  use an invalid file extension to force detection.
+            extension = "tar.??";
+          });
+      in
       {
         open = mapNullable
           (hash: callPackage ./open.nix {
@@ -191,11 +208,14 @@ let
               {
                 withGtk2 = preferGtk2;
                 withGtk3 = !preferGtk2;
+                fetchFromGitHub = fetchFromGithubOrNvidia;
               } else { };
         persistenced =
           if usePersistenced then
             mapNullable
-              (hash: callPackage (import ./persistenced.nix self hash) { })
+              (hash: callPackage (import ./persistenced.nix self hash) {
+                fetchFromGitHub = fetchFromGithubOrNvidia;
+              })
               persistencedSha256
           else { };
         fabricmanager =
