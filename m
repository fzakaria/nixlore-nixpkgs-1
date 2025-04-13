From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 13 Apr 2025 11:31:09 +0000
Message-ID: <262427.rc2041104320@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2041104320
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,756 @@
> [...]
> +            default = null;
> +            description = ''
> +              When enabled, the Homebridge UI will not collect or report cpu / memory stats
> +            '';
> +          };
> +        };
> +      };
> +    };

The vast majority of these, with the exception of `port`, seem to have no need of being hardcoded options here, so I will once again suggest you use freeform type. Makes for a cleaner service config, and makes your life way easier in the future.

I'm not too familiar with homebridge so this is just a suggestion, but I think the `ui`, `bridge`, `allowInsecure`, `userStoragePath` and `pluginPath` could all be under a larger, freeform, `settings` option, setting defaults where it makes sense (e.g. username, port, store paths).
