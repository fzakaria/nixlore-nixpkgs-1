From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ntpd: cleanup; add tests
Date: Sat, 19 Oct 2024 17:09:19 +0000
Message-ID: <349633.rc1807430206@nixpkgs.nixlore.dev>
In-Reply-To: <349633.patch.4e632e9c3fe0@nixpkgs.nixlore.dev>
References: <349633@nixpkgs.nixlore.dev> <349633.patch.4e632e9c3fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349633#discussion_r1807430206
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd.nix b/nixos/modules/services/networking/ntp/ntpd.nix
> @@ -113,34 +133,57 @@ in
> [...]
> -          ExecStart = "@${ntp}/bin/ntpd ntpd -g ${builtins.toString ntpFlags}";
> -          Type = "forking";
> -        };
> +    users.users.ntp = {
> +      isSystemUser = true;
> +      group = "ntp";
> +      description = "NTP daemon user";
> +      home = "/var/lib/ntp";

Can you remove the reference to the stateDir variable in the same commit as you removed it from the let in

This way it doesn't break eval for git bisect
