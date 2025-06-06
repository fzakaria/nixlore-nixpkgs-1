From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] luarocks-nix: disable version check
Date: Fri, 06 Jun 2025 12:21:17 +0000
Message-ID: <414504.patch.845d01c14769@nixpkgs.nixlore.dev>
In-Reply-To: <414504@nixpkgs.nixlore.dev>
References: <414504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414504/commits/845d01c14769c572df877df3ecffa2205de07638
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it might be different from the luarocks package it overrides
---
 pkgs/development/tools/misc/luarocks/luarocks-nix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
index 698c5c75bdfe..c0f2213da657 100644
--- a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
+++ b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
@@ -24,6 +24,8 @@ luarocks_bootstrap.overrideAttrs (old: {
 
   patches = [ ];
 
+  doInstallCheck = false;
+
   passthru = {
     updateScript = unstableGitUpdater {
       # tags incompletely inherited from regular luarocks
