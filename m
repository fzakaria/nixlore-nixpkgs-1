From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: make enabled module actually be enabled
Date: Wed, 11 Dec 2024 09:07:00 +0000
Message-ID: <361373.rc1879659254@nixpkgs.nixlore.dev>
In-Reply-To: <361373.rc1868001298@nixpkgs.nixlore.dev>
References: <361373@nixpkgs.nixlore.dev> <361373.rc1868001298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361373#discussion_r1879659254
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tzupdate.nix b/nixos/modules/services/misc/tzupdate.nix
> @@ -25,6 +25,7 @@ in {
>      # a service to run after you have *internet* access.
>      systemd.services.tzupdate = {
>        description = "tzupdate timezone update service";
> +      wantedBy = [ "multi-user.target" ];

I was trying to have the change minimal. However, https://github.com/NixOS/nixpkgs/issues/127984#issuecomment-2511448325 suggests setting up a timer for the service.

IMHO that's a good approach too. It can be done in a new option. Sometimes, you don't actually reboot your laptop when you cross the border, and still you'd want the timezone to be updated at some point. That also happens with phones.

So, maybe instead of telling people to run manually a service, we could tell them that theres this other option (let's say `services.tzupdate.timer.enable = true` that they can use to let tzupdate run under some schedule.

So, do you think it makes sense to add the timer too?
