From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chromium: use hashes in upstream-info.nix for tarballs in update script
Date: Wed, 14 Feb 2024 22:28:34 +0000
Message-ID: <288891.patch.0b7542f17f09@nixpkgs.nixlore.dev>
In-Reply-To: <288891@nixpkgs.nixlore.dev>
References: <288891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288891/commits/0b7542f17f09e970d775334576dacc4de6c5c271
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this patch teaches the update script to use the hash for a recompressed
chromium source tarball from the upstream-info.nix file instead of
recompressing a new tarball for an already hashed version.

(cherry picked from commit 9e33ff71831da6106fa01de7c617d495fdfd60c8)
---
 pkgs/applications/networking/browsers/chromium/update.py | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
index dc1e31e81eaf..c1d893e0cff9 100755
--- a/pkgs/applications/networking/browsers/chromium/update.py
+++ b/pkgs/applications/networking/browsers/chromium/update.py
@@ -243,11 +243,16 @@ with urlopen(RELEASES_URL) as resp:
 
         try:
             version = release["version"]
+            existing_releases = dict(map(lambda channel: (channel[1]['version'], channel[1]['hash']), last_channels.items()))
 
             if version in src_hash_cache:
                 print(f'Already got hash {src_hash_cache[version]} for {version}, skipping FOD prefetch for {channel_name_to_attr_name(channel_name)}')
 
                 channel["hash"] = src_hash_cache[version]
+            elif version in existing_releases:
+                print(f'Already got hash {existing_releases[version]} for {version} (from upstream-info.nix), skipping FOD prefetch for {channel_name_to_attr_name(channel_name)}')
+
+                channel["hash"] = existing_releases[version]
             else:
                 channel["hash"] = prefetch_src_sri_hash(
                     channel_name_to_attr_name(channel_name),
