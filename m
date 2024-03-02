From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Sat, 02 Mar 2024 18:56:00 +0000
Message-ID: <278811.rc1510021046@nixpkgs.nixlore.dev>
In-Reply-To: <278811.rc1443848576@nixpkgs.nixlore.dev>
References: <278811@nixpkgs.nixlore.dev> <278811.rc1443848576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278811#discussion_r1510021046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -230,6 +237,10 @@ in {
>        };
>        wantedBy = [ "multi-user.target" ];
>      };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.stateDir}' 0750 ${user} ${group} - -"

The module is not using DynamicUser
