From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonmail-desktop: Small consitency change of the update-script using universal build for darwin
Date: Wed, 14 Aug 2024 18:22:39 +0000
Message-ID: <334686.patch.0e6a8e80724c@nixpkgs.nixlore.dev>
In-Reply-To: <334686@nixpkgs.nixlore.dev>
References: <334686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334686/commits/0e6a8e80724cc6f8e8c71f1378357a865de34c11
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonmail-desktop/update.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protonmail-desktop/update.sh b/pkgs/by-name/pr/protonmail-desktop/update.sh
index a640b40d49e3..4b1a10f17738 100755
--- a/pkgs/by-name/pr/protonmail-desktop/update.sh
+++ b/pkgs/by-name/pr/protonmail-desktop/update.sh
@@ -9,8 +9,7 @@ latestVersion=$(curl https://api.github.com/repos/ProtonMail/inbox-desktop/relea
 
 declare -A platforms
 platforms[x86_64-linux]="amd64"
-platforms[x86_64-darwin]="x64"
-platforms[aarch64-darwin]="arm64"
+platforms[x86_64-darwin]="universal"
 
 for platform in "${!platforms[@]}"
 do
