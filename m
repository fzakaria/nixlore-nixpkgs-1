From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] common-updater-scripts,directoryListingUpdater: handle ${pname}_${version} file names
Date: Wed, 09 Oct 2024 23:29:12 +0000
Message-ID: <347619.patch.26feb287583e@nixpkgs.nixlore.dev>
In-Reply-To: <347619@nixpkgs.nixlore.dev>
References: <347619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347619/commits/26feb287583eae5b9e6bf2b273f01811d878c7d3
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these are found for example in wikimedia's directories:
<https://dumps.wikimedia.org/other/kiwix/zim/wikipedia/>
---
 pkgs/common-updater/scripts/list-directory-versions | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
index c713578beefb..a6a816d154a5 100755
--- a/pkgs/common-updater/scripts/list-directory-versions
+++ b/pkgs/common-updater/scripts/list-directory-versions
@@ -61,7 +61,7 @@ if __name__ == "__main__":
         link_url = link.get("href", None)
         if link_url is not None:
             match = re.fullmatch(
-                rf"(.*/)?{args.pname}-([\d.]+?(-[\d\w.-]+?)?)(\.tar)?(\.[^.]*)", link_url
+                rf"(.*/)?{args.pname}[-_]([\d.]+?(-[\d\w.-]+?)?)(\.tar)?(\.[^.]*)", link_url
             )
             if match:
                 version = match.group(2)
