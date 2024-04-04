From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] stdenv: remove `substituteStream --replace` deprecation warning for stable
Date: Thu, 04 Apr 2024 04:59:56 +0000
Message-ID: <301438.patch.1160998253d8@nixpkgs.nixlore.dev>
In-Reply-To: <301438@nixpkgs.nixlore.dev>
References: <301438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301438/commits/1160998253d8e25f0cf770c89ff7f6f39ba3f88f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 61171c49da11..a503266eb555 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -815,9 +815,6 @@ fi
 ######################################################################
 # Textual substitution functions.
 
-# only log once, due to max logging limit on hydra
-_substituteStream_has_warned_replace_deprecation=false
-
 substituteStream() {
     local var=$1
     local description=$2
@@ -827,12 +824,6 @@ substituteStream() {
         local replace_mode="$1"
         case "$1" in
             --replace)
-                # deprecated 2023-11-22
-                # this will either get removed, or switch to the behaviour of --replace-fail in the future
-                if ! "$_substituteStream_has_warned_replace_deprecation"; then
-                    echo "substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. ($description)" >&2
-                    _substituteStream_has_warned_replace_deprecation=true
-                fi
                 replace_mode='--replace-warn'
                 ;&
             --replace-quiet|--replace-warn|--replace-fail)
