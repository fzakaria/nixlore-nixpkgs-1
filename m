From: "Pavel Valodzka" <pavel@valodzka.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dockerTools: fixup proot/fakeroot code - exclude also dev
Date: Thu, 02 May 2024 19:55:55 +0000
Message-ID: <308603.patch.a180a54daa5b@nixpkgs.nixlore.dev>
In-Reply-To: <308603@nixpkgs.nixlore.dev>
References: <308603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308603/commits/a180a54daa5b2970b9e19e0900c347c36a50f778
X-GitHub-Login: valodzka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finish work of commit 49119155125e4ce346e2881eb5dd2f79515b8e18, avoid to arhive also /dev which can fail and never usefull in containers
---
 pkgs/build-support/docker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 1d1989d27fbb..9788a56d6520 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -958,6 +958,7 @@ rec {
                 eval "$fakeRootCommands"
                 tar \
                   --sort name \
+                  --exclude=./dev \
                   --exclude=./proc \
                   --exclude=./sys \
                   --exclude=.${builtins.storeDir} \
