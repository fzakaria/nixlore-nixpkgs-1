From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raycast: remove pipefail
Date: Wed, 05 Jun 2024 16:38:29 +0000
Message-ID: <317500.patch.d49161730530@nixpkgs.nixlore.dev>
In-Reply-To: <317500@nixpkgs.nixlore.dev>
References: <317500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317500/commits/d49161730530fdc979d18b97c926db12e52d22e6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `pipefail` is set by default in writeShellApplication

Source: https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeShellApplication
(cherry picked from commit dcf680520d3fd28b793adbac9d4fef7e99579d62)
---
 pkgs/os-specific/darwin/raycast/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/raycast/default.nix b/pkgs/os-specific/darwin/raycast/default.nix
index bb6948c42110..4c326a5b6122 100644
--- a/pkgs/os-specific/darwin/raycast/default.nix
+++ b/pkgs/os-specific/darwin/raycast/default.nix
@@ -45,7 +45,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       common-updater-scripts
     ];
     text = ''
-      set -eo pipefail
       url=$(curl --silent "https://releases.raycast.com/releases/latest?build=universal")
       version=$(echo "$url" | jq -r '.version')
       update-source-version raycast "$version" --file=./pkgs/os-specific/darwin/raycast/default.nix
