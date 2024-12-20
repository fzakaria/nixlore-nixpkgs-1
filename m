From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgs, nixos)/unl0kr - update to accomodate upstream changes
Date: Fri, 20 Dec 2024 20:02:52 +0000
Message-ID: <362825.rc1894345802@nixpkgs.nixlore.dev>
In-Reply-To: <362825.rc1889565291@nixpkgs.nixlore.dev>
References: <362825@nixpkgs.nixlore.dev> <362825.rc1889565291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362825#discussion_r1894345802
X-GitHub-Login: hustlerone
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

You're right, it works now (although is now victim of a race condition. I'll probably look when it should start)
