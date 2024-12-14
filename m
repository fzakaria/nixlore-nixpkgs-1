From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/weechat: Drop user home directory configuration
Date: Sat, 14 Dec 2024 16:26:31 +0000
Message-ID: <365208.patch.e66ee6f45f1c@nixpkgs.nixlore.dev>
In-Reply-To: <365208@nixpkgs.nixlore.dev>
References: <365208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365208/commits/e66ee6f45f1ce59a07a5fc88f2c95bb3dc06a01a
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configuring an user home directory also enables several invocations and
mechanisms, e.g. SSH authorized_keys or bashrc, which is bad from a
security perspective. The service doesn't need that at all and the
environment is set up over different ways now. So drop it.

This doesn't change the current behaviour.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/weechat.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
index 0c1c17c8fc15..df6eadeb5e6d 100644
--- a/nixos/modules/services/misc/weechat.nix
+++ b/nixos/modules/services/misc/weechat.nix
@@ -37,9 +37,7 @@ in
     users = {
       groups.weechat = { };
       users.weechat = {
-        createHome = true;
         group = "weechat";
-        home = cfg.root;
         isSystemUser = true;
       };
     };
