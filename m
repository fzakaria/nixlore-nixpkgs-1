From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] kavita: run nuget upgrade after npm upgrade in script
Date: Mon, 15 Jan 2024 23:37:20 +0000
Message-ID: <281236.patch.382bb96018df@nixpkgs.nixlore.dev>
In-Reply-To: <281236@nixpkgs.nixlore.dev>
References: <281236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281236/commits/382bb96018df9eee7e4e75743ad9d91a7f7efcb3
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/kavita/update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/kavita/update.sh b/pkgs/servers/web-apps/kavita/update.sh
index 2ada369e91d2..c2d793dc5e3f 100755
--- a/pkgs/servers/web-apps/kavita/update.sh
+++ b/pkgs/servers/web-apps/kavita/update.sh
@@ -13,8 +13,8 @@ popd
 
 update-source-version kavita "$latest_version"
 
-$(nix-build -A kavita.backend.fetch-deps --no-out-link)
-
-cd "$(dirname "${BASH_SOURCE[0]}")"
+pushd "$(dirname "${BASH_SOURCE[0]}")"
 sed -E 's#\bnpmDepsHash = ".*?"#npmDepsHash = "'"$npmDepsHash"'"#' -i default.nix
+popd
 
+$(nix-build -A kavita.backend.fetch-deps --no-out-link)
