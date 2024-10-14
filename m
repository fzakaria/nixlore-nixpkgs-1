From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Mon, 14 Oct 2024 23:13:55 +0000
Message-ID: <348396.rc1800219571@nixpkgs.nixlore.dev>
In-Reply-To: <348396.rc1799758621@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.rc1799758621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1800219571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
> @@ -341,25 +341,66 @@ in {
>            '' }
>            chmod 640 ${runConfig}
>          '';
> -        serviceConfig = {
> +        serviceConfig = rec {

I generally try not to make people override the systemd unit, as that is not well disoverable for new users.

Ideally we'd be tracking bogons in a central place, so we don't have to copy them around between modules. I think I'd like to leave this out of scope for now.
