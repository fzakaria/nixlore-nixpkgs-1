From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ntpd: cleanup; add tests
Date: Sat, 19 Oct 2024 18:26:51 +0000
Message-ID: <349633.rc1807444272@nixpkgs.nixlore.dev>
In-Reply-To: <349633.rc1807430206@nixpkgs.nixlore.dev>
References: <349633@nixpkgs.nixlore.dev> <349633.rc1807430206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349633#discussion_r1807444272
X-GitHub-Login: pyrox0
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

Done!
