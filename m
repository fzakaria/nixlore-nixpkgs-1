From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf: use correct output files when used with dnsmasq
Date: Thu, 17 Oct 2024 16:29:00 +0000
Message-ID: <349320.rc1805083751@nixpkgs.nixlore.dev>
In-Reply-To: <349320.patch.403604ca66e8@nixpkgs.nixlore.dev>
References: <349320@nixpkgs.nixlore.dev> <349320.patch.403604ca66e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349320#discussion_r1805083751
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
> @@ -134,6 +142,8 @@ in
>      (lib.mkIf cfg.enable {
>        users.groups.resolvconf = {};
>  
> +      networking.resolvconf.subscriberFiles = [ "/etc/resolv.conf" ];

I did this instead of a default, so it would be merged with the other values.
