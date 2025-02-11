From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Tue, 11 Feb 2025 16:06:24 +0000
Message-ID: <373576.rc1951137839@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1917417205@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1917417205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1951137839
X-GitHub-Login: ibizaman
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

What about using a [freeform submodule](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules) here?
