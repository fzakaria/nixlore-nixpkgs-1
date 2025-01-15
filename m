From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Wed, 15 Jan 2025 22:26:37 +0000
Message-ID: <373576.rc1917417205@nixpkgs.nixlore.dev>
In-Reply-To: <373576.patch.3e40ff7bbe0b@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.patch.3e40ff7bbe0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1917417205
X-GitHub-Login: bjornfor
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

settingsCombined can be removed now and replaced with `cfg.settings` everywhere, I think.
