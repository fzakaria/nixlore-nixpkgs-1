From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: use absolute binary paths instead of relative paths
Date: Fri, 08 Dec 2023 14:38:42 +0000
Message-ID: <270444.rc1420569649@nixpkgs.nixlore.dev>
In-Reply-To: <270444.patch.41b27d7f4b3d@nixpkgs.nixlore.dev>
References: <270444@nixpkgs.nixlore.dev> <270444.patch.41b27d7f4b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270444#discussion_r1420569649
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node.nix b/nixos/tests/ceph-single-node.nix
> @@ -181,17 +181,6 @@ let
>      monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
>      monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
>      monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
> -
> -    # Enable the dashboard and recheck health

Not a blocker for merging, but can you comment out the check instead of removing? Also, a comment linking to the upstreaming issue would be helpful. This check will need to be added back once it is resolved.
