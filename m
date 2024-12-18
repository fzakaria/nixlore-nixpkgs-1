From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.tun2socks: init module
Date: Wed, 18 Dec 2024 02:30:13 +0000
Message-ID: <348055.rc1889519861@nixpkgs.nixlore.dev>
In-Reply-To: <348055.patch.7a44ed332ece@nixpkgs.nixlore.dev>
References: <348055@nixpkgs.nixlore.dev> <348055.patch.7a44ed332ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348055#discussion_r1889519861
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tun2socks.nix b/nixos/modules/services/networking/tun2socks.nix
> @@ -0,0 +1,98 @@
> [...]
> +              description = "The proxy to use [protocol://]host[:port]";
> +            };
> +          };
> +        };
> +      };
> +
> +      configFile = lib.mkOption {
> +        default = settingsFormat.generate "/var/lib/tun2socks/config.yaml" cfg.settings;

```suggestion
        default = settingsFormat.generate "config.yaml" cfg.settings;
```

path here is unneeded and confused (is the path actually irrelevant since it is passed directly to the program?), a quick search: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+settingsFormat.generate&type=code
