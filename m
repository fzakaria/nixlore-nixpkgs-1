From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unstableGitUpdater: make version complaint with conventions
Date: Tue, 06 Feb 2024 07:29:57 +0000
Message-ID: <286673.patch.1179eaf227e1@nixpkgs.nixlore.dev>
In-Reply-To: <286673@nixpkgs.nixlore.dev>
References: <286673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286673/commits/1179eaf227e12298cb4f209981d4bdfb218ffe56
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/unstable-updater.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
index 29b7fcf19679..d3f284c30d6b 100644
--- a/pkgs/common-updater/unstable-updater.nix
+++ b/pkgs/common-updater/unstable-updater.nix
@@ -79,7 +79,7 @@ let
     commit_date="$(${git}/bin/git show -s --pretty='format:%cs')"
     commit_sha="$(${git}/bin/git show -s --pretty='format:%H')"
     if [[ -z "$use_stable_version" ]]; then
-        new_version="unstable-$commit_date"
+        new_version="0-unstable-$commit_date"
     else
         depth=100
         while (( $depth < 10000 )); do
