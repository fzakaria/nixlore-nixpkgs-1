From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: make address families in systemd service less restrictive
Date: Tue, 19 Nov 2024 11:57:04 +0000
Message-ID: <357234.patch.9018408f4ac2@nixpkgs.nixlore.dev>
In-Reply-To: <357234@nixpkgs.nixlore.dev>
References: <357234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357234/commits/9018408f4ac2a831136c5bec919d128e3a5c2ce4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is to support LEGO's capability to spawn an external process that
solves the DNS-01 challenge. In particular, this enables a setup where LEGO
runs a shell script that uses nsd-control to add an appropriate zone to a
local NSD instance.

(cherry picked from commit d9bf91700e617512efc2f62202117f442f1ad3c4)
---
 nixos/modules/security/acme/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 140fa590efef..4601a6e908dd 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -87,6 +87,8 @@ let
     RestrictAddressFamilies = [
       "AF_INET"
       "AF_INET6"
+      "AF_UNIX"
+      "AF_NETLINK"
     ];
     RestrictNamespaces = true;
     RestrictRealtime = true;
