From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: make enabled module actually be enabled
Date: Wed, 04 Dec 2024 16:35:28 +0000
Message-ID: <361373.rc1869908936@nixpkgs.nixlore.dev>
In-Reply-To: <361373.rc1868001298@nixpkgs.nixlore.dev>
References: <361373@nixpkgs.nixlore.dev> <361373.rc1868001298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361373#discussion_r1869908936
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

@xanderio I’m not sure what you’re referring to.

I’m suggesting changing
```nix
    # We provide a one-shot service which can be manually run. We could
    # provide a service that runs on startup, but it's tricky to get
    # a service to run after you have *internet* access.
```
to something like, “We provide a one-shot service that runs at startup once network interfaces are up, but we can’t ensure we actually have *Internet* access at that point. It can also be run manually.”

I don’t think the `after` options affect any part of the existing comment.
