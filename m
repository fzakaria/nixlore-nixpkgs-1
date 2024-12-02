From: "Pavel Valodzka" <pavel@valodzka.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dockerTools: fixup proot/fakeroot code - exclude also dev
Date: Mon, 02 Dec 2024 08:46:49 +0000
Message-ID: <361019.patch.98124c178958@nixpkgs.nixlore.dev>
In-Reply-To: <361019@nixpkgs.nixlore.dev>
References: <361019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361019/commits/98124c1789589d7934d950ce58eae6fdfd250464
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finish work of commit 49119155125e4ce346e2881eb5dd2f79515b8e18, avoid to arhive also /dev which can fail and never usefull in containers

(cherry picked from commit a180a54daa5b2970b9e19e0900c347c36a50f778)
---
 pkgs/build-support/docker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index c19df2937539..5242d24ca84e 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -974,6 +974,7 @@ rec {
                 eval "$fakeRootCommands"
                 tar \
                   --sort name \
+                  --exclude=./dev \
                   --exclude=./proc \
                   --exclude=./sys \
                   --exclude=.${builtins.storeDir} \
