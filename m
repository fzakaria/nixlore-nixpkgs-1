From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages_latest.prl-tools: skip git commit in update.sh
Date: Sun, 12 Jan 2025 16:59:16 +0000
Message-ID: <373235.patch.0e07558818c3@nixpkgs.nixlore.dev>
In-Reply-To: <373235@nixpkgs.nixlore.dev>
References: <373235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373235/commits/0e07558818c34afebb6e5293c1e115dd1be19668
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d87aec31fa73c2971ef14b4017624adae9775fe7)
---
 pkgs/os-specific/linux/prl-tools/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/prl-tools/update.sh b/pkgs/os-specific/linux/prl-tools/update.sh
index b1000fbd966c..a720ca8856db 100755
--- a/pkgs/os-specific/linux/prl-tools/update.sh
+++ b/pkgs/os-specific/linux/prl-tools/update.sh
@@ -37,5 +37,4 @@ sha256="$(nix store prefetch-file $dmg_url --json | jq -r '.hash')"
 sed -i -e "s,version = \"$old_version\",version = \"$version\"," \
     -e "s,hash = \"sha256-.*\",hash = \"$sha256\"," "$path"
 
-git commit -qm "linuxPackages_latest.prl-tools: $old_version -> $version" "$path"
 echo "Updated linuxPackages_latest.prl-tools $old_version -> $version"
