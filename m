From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] firefox-bin, thunderbird-bin: tweak updater's formatting
Date: Fri, 13 Dec 2024 07:24:26 +0000
Message-ID: <364827.patch.daa846e59dfb@nixpkgs.nixlore.dev>
In-Reply-To: <364827@nixpkgs.nixlore.dev>
References: <364827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364827/commits/daa846e59dfbeaffb983777a91e6a8c8d1b8d622
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tiny change should make the result nixfmt-conformant.

(cherry picked from commit 3067835b64aea64d029d989f9414141125d61f0c)
---
 pkgs/applications/networking/browsers/firefox-bin/update.nix   | 3 ++-
 .../networking/mailreaders/thunderbird-bin/release_sources.nix | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
index 3934fe5610ff..6f8448a18a30 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/update.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/update.nix
@@ -79,7 +79,8 @@ writeScript "update-${pname}" ''
                  tr " " ":"`; do
       # create an entry for every locale
       cat >> $tmpfile <<EOF
-      { url = "$url$version/`echo $line | cut -d":" -f3`";
+      {
+        url = "$url$version/`echo $line | cut -d":" -f3`";
         locale = "`echo $line | cut -d":" -f3 | sed "s/$arch\///" | sed "s/\/.*//"`";
         arch = "$arch";
         sha256 = "`echo $line | cut -d":" -f1`";
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 78c56f5a1ab0..76255bea585b 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -793,5 +793,5 @@
       arch = "linux-i686";
       sha256 = "f3ba1f101bc1cc33fbca683c2d3999e5ee24790a8492f08fd7cfeaea9d451ae5";
     }
-    ];
+  ];
 }
