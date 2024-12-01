From: "Boris Bera" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/co/coredns/package.nix
Date: Sun, 01 Dec 2024 16:36:30 +0000
Message-ID: <360798.patch.dac2e83056d0@nixpkgs.nixlore.dev>
In-Reply-To: <360798@nixpkgs.nixlore.dev>
References: <360798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360798/commits/dac2e83056d0ebdb3c7cc45f672a6bcacaa77f9c
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/co/coredns/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 62037dd1a9aa..5e9502bb0da2 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -43,7 +43,7 @@ buildGoModule rec {
           formatPlugin = { name, repo, ... }: "${name}:${repo}";
         in
         if position == "end-of-file" then
-          "echo ${formatPlugin plugin} >> plugin.cfg"
+          "echo '${formatPlugin plugin}' >> plugin.cfg"
         else if position == "start-of-file" then
           "sed -i '1i ${formatPlugin plugin}' plugin.cfg"
         else if lib.hasAttrByPath [ "before" ] position then
