From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Wed, 25 Oct 2023 08:20:28 +0000
Message-ID: <263203.rc1371346676@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.b16365b3938f@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.b16365b3938f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1371346676
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/initiator.nix b/nixos/modules/services/networking/iscsi/initiator.nix
> @@ -52,25 +52,27 @@ in
> [...]
>  
> -    systemd.services."iscsid".wantedBy = [ "multi-user.target" ];
> +    systemd.services."iscsid" = {
> +      wantedBy = [ "multi-user.target" ];
> +      preStart =
> +        let
> +          extraCfgDumper = optionalString (cfg.extraConfigFile != null) ''
> +            if [ -f "${cfg.extraConfigFile}" ]; then

Should this condition use `-s` instead, to check for a non-empty file? Then it would support `cfg.extraConfigFile` being a symlink.
