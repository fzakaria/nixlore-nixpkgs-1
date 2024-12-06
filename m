From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: make enabled module actually be enabled
Date: Fri, 06 Dec 2024 10:07:50 +0000
Message-ID: <361373.rc1872978829@nixpkgs.nixlore.dev>
In-Reply-To: <361373.rc1868001298@nixpkgs.nixlore.dev>
References: <361373@nixpkgs.nixlore.dev> <361373.rc1868001298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361373#discussion_r1872978829
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tzupdate.nix b/nixos/modules/services/misc/tzupdate.nix
> @@ -25,6 +25,7 @@ in {
>      # a service to run after you have *internet* access.
>      systemd.services.tzupdate = {
>        description = "tzupdate timezone update service";
> +      wantedBy = [ "multi-user.target" ];

Let's just say I've wrote that before me first tea of the day ^^'.
