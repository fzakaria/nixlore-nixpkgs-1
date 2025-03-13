From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] avalonia: don't run dotnet fetch-deps script twice
Date: Thu, 13 Mar 2025 03:19:33 +0000
Message-ID: <389421.patch.e9342c63d803@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/e9342c63d80316b420e42a2f7d45ce44b889b922
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/Mic92/nix-update/pull/324
---
 pkgs/by-name/av/avalonia/update.bash | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/av/avalonia/update.bash b/pkgs/by-name/av/avalonia/update.bash
index b0ceaaa03eec..85b6600de5a9 100755
--- a/pkgs/by-name/av/avalonia/update.bash
+++ b/pkgs/by-name/av/avalonia/update.bash
@@ -4,8 +4,9 @@
 
 set -euo pipefail
 
+export NIXPKGS_ALLOW_INSECURE=1 # uses EOL dotnet-sdk-7
 package="$UPDATE_NIX_ATTR_PATH"
-nix-update "$package"
+nix-update "$package" --src-only
 src=$(nix-build -A "$package".src --no-out-link)
 npmDepsFile=$(nix-instantiate --eval -A "$package".npmDepsFile)
 (
