From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.bitbake-vim: disable auto-updates
Date: Sun, 27 Apr 2025 13:13:21 +0000
Message-ID: <402280.patch.201a8e9d386f@nixpkgs.nixlore.dev>
In-Reply-To: <402280@nixpkgs.nixlore.dev>
References: <402280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402280/commits/201a8e9d386fff30e9b30c2a1c7c64814bec4269
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/bitbake-vim/default.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
index fc811bb0ff8a..1527c7596cbf 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
@@ -7,6 +7,8 @@ vimUtils.buildVimPlugin rec {
   pname = "bitbake-vim";
   version = "2.10.4";
 
+  # The tags are very messy on the upstream repo. We prefer disabling automatic updates for this plugin.
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "openembedded";
     repo = "bitbake";
