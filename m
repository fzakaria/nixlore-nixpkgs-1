From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] avalonia: don't run dotnet fetch-deps script twice
Date: Tue, 11 Mar 2025 14:37:47 +0000
Message-ID: <388989.patch.303b868e24b2@nixpkgs.nixlore.dev>
In-Reply-To: <388989@nixpkgs.nixlore.dev>
References: <388989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388989/commits/303b868e24b2184caff178de15110d31aff01460
X-GitHub-Login: gepbird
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
