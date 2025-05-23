From: "Lach" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: allow setting dnssec
Date: Fri, 23 May 2025 17:27:57 +0000
Message-ID: <410239.patch.524f06ec610b@nixpkgs.nixlore.dev>
In-Reply-To: <410239@nixpkgs.nixlore.dev>
References: <410239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410239/commits/524f06ec610b486983a187f363d54b8433c2b85d
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Netbird is now able to automatically disable DNSSEC for its own interface:

https://github.com/netbirdio/netbird/commit/b2a10780af2269c38c60b51db9dc77704e7a7922
---
 nixos/modules/services/networking/netbird.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 1dc5267563dd..06888c5be59e 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -592,6 +592,7 @@ in
             "org.freedesktop.resolve1.set-default-route",
             "org.freedesktop.resolve1.set-dns-servers",
             "org.freedesktop.resolve1.set-domains",
+            "org.freedesktop.resolve1.set-dnssec",
           ];
           var users = ${builtins.toJSON (toHardenedClientList (client: client.user.name))};
 
