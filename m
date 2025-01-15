From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Wed, 15 Jan 2025 22:32:51 +0000
Message-ID: <373576.rc1917422192@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1917417205@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1917417205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1917422192
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -7,6 +7,20 @@
> [...]
> +  settingsFormat = pkgs.formats.xml { };
> +  settingsDefault = {
> +    Port = 8989;
> +    BindAddress = "*";
> +    AuthenticationMethod = "None";
> +    UpdateMechanism = "external";
> +  };
> +  settingsCombined = settingsDefault // cfg.settings;

i think we can not. If we would do so, and define it as "default". And then the user provides the settings. It will not get "merged" (`//`) together. instead the default gets replaced with the settings provided.
Some settings like `UpdateMechanism` make sense to keep them if not provided in another way.
