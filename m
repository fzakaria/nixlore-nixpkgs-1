From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unstableGitUpdater: use `stableVersion` by default
Date: Tue, 27 Feb 2024 08:40:57 +0000
Message-ID: <291760.patch.4351c85602bb@nixpkgs.nixlore.dev>
In-Reply-To: <291760@nixpkgs.nixlore.dev>
References: <291760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291760/commits/4351c85602bb043f6c40131b74a3120031e83d69
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/unstable-updater.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
index f3f380ab75d8..2e338635d091 100644
--- a/pkgs/common-updater/unstable-updater.nix
+++ b/pkgs/common-updater/unstable-updater.nix
@@ -10,7 +10,7 @@
 # commit.
 { url ? null # The git url, if empty it will be set to src.gitRepoUrl
 , branch ? null
-, stableVersion ? false # Use version format according to RFC 147 (i.e. LAST_TAG-unstable-YYYY-MM-DD or 0-unstable-YYYY-MM-DD)
+, stableVersion ? true # Use version format according to RFC 147 (i.e. LAST_TAG-unstable-YYYY-MM-DD or 0-unstable-YYYY-MM-DD)
 , tagPrefix ? "" # strip this prefix from a tag name when using stable version
 , shallowClone ? true
 }:
