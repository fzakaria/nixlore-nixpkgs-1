From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Sun, 14 Apr 2024 06:21:58 +0000
Message-ID: <303442.rc1564498745@nixpkgs.nixlore.dev>
In-Reply-To: <303442.patch.c1104aee4de8@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev> <303442.patch.c1104aee4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#discussion_r1564498745
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -226,37 +232,6 @@ in {
>            ++ lib.optional cfg.ubridge.enable "ubridge";
>          User = "gns3";
>          WorkingDirectory = "%S/gns3";
> -
> -        # Hardening

Add a comment stating that these SystemD hardenings are incompatible with GNS3 (DynamicUsers, and NoNewPrivileges)
