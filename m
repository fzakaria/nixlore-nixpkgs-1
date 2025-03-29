From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osquery: fix update script
Date: Sat, 29 Mar 2025 20:41:42 +0000
Message-ID: <394426.patch.ee495663d0ec@nixpkgs.nixlore.dev>
In-Reply-To: <394426@nixpkgs.nixlore.dev>
References: <394426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394426/commits/ee495663d0ec679788b45fa4114436bf4c753b47
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct the file path which was broken by 7d30c4093
---
 pkgs/by-name/os/osquery/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osquery/update.py b/pkgs/by-name/os/osquery/update.py
index d593154e78a8..3bb24c68a528 100644
--- a/pkgs/by-name/os/osquery/update.py
+++ b/pkgs/by-name/os/osquery/update.py
@@ -9,7 +9,7 @@ OWNER = 'osquery'
 REPO = 'osquery'
 OPENSSL_VERSION_PAT = re.compile(r'^set\(OPENSSL_VERSION "(.*)"\)')
 OPENSSL_SHA256_PAT = re.compile(r'^set\(OPENSSL_ARCHIVE_SHA256 "(.*)"\)')
-INFO_PATH = 'pkgs/tools/system/osquery/info.json'
+INFO_PATH = 'pkgs/by-name/os/osquery/info.json'
 
 
 def download_str(url):
