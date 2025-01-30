From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] no-broken-symlinks: clean up error log output
Date: Thu, 30 Jan 2025 18:12:24 +0000
Message-ID: <378079.patch.5926f753b315@nixpkgs.nixlore.dev>
In-Reply-To: <378079@nixpkgs.nixlore.dev>
References: <378079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378079/commits/5926f753b31528738be20c2826005c59ee72167d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/no-broken-symlinks.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
index 6609c08e8436..e2694c2b7bde 100644
--- a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
+++ b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
@@ -51,10 +51,10 @@ noBrokenSymlinks() {
     fi
 
     if [[ $path == "$symlinkTarget" ]]; then
-      nixErrorLog "the symlink $path is reflexive $symlinkTarget"
+      nixErrorLog "the symlink $path is reflexive"
       numReflexiveSymlinks+=1
     elif [[ ! -e $symlinkTarget ]]; then
-      nixErrorLog "the symlink $path points to a missing target $symlinkTarget"
+      nixErrorLog "the symlink $path points to a missing target: $symlinkTarget"
       numDanglingSymlinks+=1
     else
       nixDebugLog "the symlink $path is irreflexive and points to a target which exists"
