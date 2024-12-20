From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgs, nixos)/unl0kr - update to accomodate upstream changes
Date: Fri, 20 Dec 2024 18:58:51 +0000
Message-ID: <362825.rc1894285248@nixpkgs.nixlore.dev>
In-Reply-To: <362825.rc1889565291@nixpkgs.nixlore.dev>
References: <362825@nixpkgs.nixlore.dev> <362825.rc1889565291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362825#discussion_r1894285248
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

> > I'm attempting to use the password agent from upstream, rewritten in C.
> 
> Yes. The buffybox package has upstream unit files that can be included in initrd automatically by setting `boot.initrd.systemd.packages = [ buffybox ];` so you don't have to reimplement the units yourself here.
> 
> > I currently don't know how to debug the systemd service, is there a manual entry for debugging stage 1 services?
> 
> You can get a debug shell in systemd initrd by adding the `rd.systemd.debug_shell` kernel param and switching to VT9

After testing and debugging I've noticed that:
- Manually starting the agent on the debug shell makes it magically run
- The systemd service is inactive (dead)
