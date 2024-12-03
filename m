From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: make enabled module actually be enabled
Date: Tue, 03 Dec 2024 16:03:49 +0000
Message-ID: <361373.rc1868001298@nixpkgs.nixlore.dev>
In-Reply-To: <361373.patch.a6c31c856b44@nixpkgs.nixlore.dev>
References: <361373@nixpkgs.nixlore.dev> <361373.patch.a6c31c856b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361373#discussion_r1868001298
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tzupdate.nix b/nixos/modules/services/misc/tzupdate.nix
> @@ -25,6 +25,7 @@ in {
>      # a service to run after you have *internet* access.
>      systemd.services.tzupdate = {
>        description = "tzupdate timezone update service";
> +      wantedBy = [ "multi-user.target" ];

The comment above indicates that this isn’t done because we don’t (or might not?) have Internet access at this point.

I think it’s reasonable to run at startup anyway, and have the service fail if there’s no Internet (or does it just succeed without changing the time?), but the comment should be changed if so.
