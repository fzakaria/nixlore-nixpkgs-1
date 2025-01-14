From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Tue, 14 Jan 2025 11:42:22 +0000
Message-ID: <373576.rc1914682398@nixpkgs.nixlore.dev>
In-Reply-To: <373576.patch.3e40ff7bbe0b@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.patch.3e40ff7bbe0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1914682398
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -48,26 +82,41 @@ in
> [...]
> -      description = "Sonarr";
> -      after = [ "network.target" ];
> -      wantedBy = [ "multi-user.target" ];
> +    systemd.services.sonarr =
> +      let
> +        # add empty ApiKey so it can be replaced afterwards
> +        configContent =
> +          settingsCombined // (lib.optionalAttrs (cfg.apiKeyFile != "") { ApiKey = "#APIKEY#"; });

Are the hashes around APIKEY something upstream uses? If not I think `@` is a more common "wrapper" for strings to be replaced.
