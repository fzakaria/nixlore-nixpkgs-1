From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 28 Apr 2025 09:37:07 +0000
Message-ID: <262427.rc2063297164@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2063297164
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,549 @@
> [...]
> +      defaultConfigUIPlatform
> +    ];
> +  };
> +
> +  defaultConfigFile = pkgs.writeTextFile {
> +    name = "config.json";
> +    text = builtins.toJSON defaultConfig;
> +  };

I'm not sure if it's possible since you use the `defaultConfig`, but you might be able to do

```suggestion
  defaultConfigFile = settingsFormat.generate "config.json" defaultConfig;
```

Same goes for the `nixOverrideConfigFile`.
