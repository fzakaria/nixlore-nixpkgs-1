From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Tue, 19 Nov 2024 11:54:02 +0000
Message-ID: <355785.rc1848206757@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1847711433@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1847711433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1848206757
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault/default.nix b/nixos/modules/services/web-apps/porn-vault/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +            See https://gitlab.com/porn-vault/porn-vault/-/blob/dev/config.example.json
> +          '';
> +          default = defaultConfig;
> +          apply = lib.recursiveUpdate defaultConfig;
> +        };
> +      };
> +    };
> +  };

I can remove the option to disable it if you really want me to do so, but I do believe it would be useful to support disabling it. For instance, one could disable it and then do

```nix
environment.etc."porn-vault/config.json".source = fetchUrl {
  url = some-domain/some-file.json;
  hash = whatever;
}};
```

to grab a config file from elsewhere, if for whatever reason they have it stored somewhere else.

Or they could be tweaking their config (personally I never really messed much with the config, but I do know that PV has some plugin options and stuff so I imagine it’s possible for one to need to do some tweaking) and stuff, in which case it could be annoying to rebuild the system every time. This way they could manually provide the config in /etc and then once they finish nixing it rebuild with that enabled.

Tho PV config is mostly static I think, so it wouldn’t be that much of a problem either.

And the user could always import a json in the settings if they don’t want at all to nix it. 

Actually, I think the fetchurl thing would be entirely possible inside the settings key too, they wouldn’t need to disable the module-managed settings for that.

Yeah actually I think you’re right, I could remove the settings.enable thing. I’ll do that later today.

(as you can see, I changed my mind midway through writing this comment lmao)
