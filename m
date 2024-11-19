From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mopidy: restart the systemd service on failure
Date: Tue, 19 Nov 2024 12:50:16 +0000
Message-ID: <357250.rc1848303386@nixpkgs.nixlore.dev>
In-Reply-To: <357250.rc1848294542@nixpkgs.nixlore.dev>
References: <357250@nixpkgs.nixlore.dev> <357250.rc1848294542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357250#discussion_r1848303386
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
> @@ -83,6 +83,7 @@ in {
>        description = "mopidy music player daemon";
>        serviceConfig = {
>          ExecStart = "${mopidyEnv}/bin/mopidy --config ${concatStringsSep ":" ([mopidyConf] ++ cfg.extraConfigFiles)}";
> +        Restart = "always";

Indeed, thank you. I've updated this.
