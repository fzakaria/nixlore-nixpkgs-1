From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: fix LimitNOFILE limit
Date: Wed, 03 Jan 2024 17:43:37 +0000
Message-ID: <278531.patch.9e93abb2fd8e@nixpkgs.nixlore.dev>
In-Reply-To: <278531@nixpkgs.nixlore.dev>
References: <278531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278531/commits/9e93abb2fd8e5b20acfd920cbd514f000374fae6
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the second time, somebody thought setting the NOFILE limit to
`infinity` was a good idea, which breaks a whole lot of systems.

I can’t easily remove the option like the upstream change does, so for
now it sets it to the high-but-bounded number as proposed in the
original PR. We are gonna have to remove once the merged PR lands.
---
 nixos/modules/virtualisation/docker.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index b0d61ee06091..cc58811de6a7 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -193,6 +193,12 @@ in
             ""
             "${pkgs.procps}/bin/kill -s HUP $MAINPID"
           ];
+
+          # Fix from https://github.com/containerd/containerd/pull/4475
+          # (see also https://github.com/containerd/containerd/pull/7566 )
+          # Setting this to infinity breaks e.g. cupsd inside docker
+          # So we reset to the default value.
+          LimitNOFILE = 1048576;
         };
 
         path = [ pkgs.kmod ] ++ optional (cfg.storageDriver == "zfs") pkgs.zfs
