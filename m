From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vdr: updates 2023/12
Date: Mon, 01 Jan 2024 14:17:21 +0000
Message-ID: <277792.rc1439035781@nixpkgs.nixlore.dev>
In-Reply-To: <277792.patch.1c326dcb4f7a@nixpkgs.nixlore.dev>
References: <277792@nixpkgs.nixlore.dev> <277792.patch.1c326dcb4f7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277792#discussion_r1439035781
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/vdr.nix b/nixos/modules/services/hardware/vdr.nix
> @@ -45,6 +45,7 @@ in {
>      systemd.services.vdr = {
>        description = "VDR";
>        wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];

Do you mean `network.target` or rather `network-online.target`?
See https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/
