From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgs, nixos)/unl0kr - update to accomodate upstream changes
Date: Wed, 18 Dec 2024 03:39:21 +0000
Message-ID: <362825.rc1889565291@nixpkgs.nixlore.dev>
In-Reply-To: <362825.patch.66e4c2103dc8@nixpkgs.nixlore.dev>
References: <362825@nixpkgs.nixlore.dev> <362825.patch.66e4c2103dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362825#discussion_r1889565291
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -84,60 +81,62 @@ in
> [...]
> +      ]) ++ ([
> +        "${cfg.package}/libexec/unl0kr-agent"
> +      ]);
>        services = {
> -        unl0kr-ask-password = {
> -          description = "Forward Password Requests to unl0kr";
> +        unl0kr-agent = {
> +          description = "Dispatch Password Requests to unl0kr";

Did you try just adding `buffybox` to `boot.initrd.systemd.packages` rather than duplicating the upstream systemd units? Would be a lot cleaner. Should just need to manually add the necessary `wantedBy` to the `path` unit.
