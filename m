From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unpackPhase: fail when tar extract would overwrite files
Date: Fri, 13 Sep 2024 22:12:07 +0000
Message-ID: <341678.patch.b9e8b7a6c391@nixpkgs.nixlore.dev>
In-Reply-To: <341678@nixpkgs.nixlore.dev>
References: <341678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341678/commits/b9e8b7a6c391da5bbcb3d50d61f7ad2f2a303d10
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 3c197171e801..5502346acb42 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1219,12 +1219,16 @@ _defaultUnpack() {
                 # disregard the error code from the xz invocation. Otherwise,
                 # it can happen that tar exits earlier, causing xz to fail
                 # from a SIGPIPE.
-                (XZ_OPT="--threads=$NIX_BUILD_CORES" xz -d < "$fn"; true) | tar xf - --mode=+w --warning=no-timestamp
+                #
+                # keep-old-files will cause tar to fail if it would overwrite files with the same name but
+                # different cases on case insensitive filesystems (darwin) preventing cross-platform
+                # package hash mismatches
+                (XZ_OPT="--threads=$NIX_BUILD_CORES" xz -d < "$fn"; true) | tar xf - --keep-old-files --mode=+w --warning=no-timestamp
                 ;;
             *.tar | *.tar.* | *.tgz | *.tbz2 | *.tbz)
                 # GNU tar can automatically select the decompression method
                 # (info "(tar) gzip").
-                tar xf "$fn" --mode=+w --warning=no-timestamp
+                tar xf "$fn" --keep-old-files --mode=+w --warning=no-timestamp
                 ;;
             *)
                 return 1
