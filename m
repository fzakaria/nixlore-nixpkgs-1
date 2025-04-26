From: "nfgrep" <nfgrep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sat, 26 Apr 2025 22:21:40 +0000
Message-ID: <262427.rc2061648962@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2061648962
X-GitHub-Login: nfgrep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,549 @@
> [...]
> +        Allow unauthenticated requests (for easier hacking).
> +        In homebridge's own installer, this is enabled by default.
> +        Needs to be enabled if you want to control accessories:
> +        https://github.com/homebridge/homebridge-config-ui-x/wiki/Enabling-Accessory-Control
> +      '';
> +    };
> +
> +    userStoragePath = mkOption {

Nit: could this just be `storagePath` ? Maybe there's a reason its prefixed with "user" that I don't know (I'm not at all familiar with the homebridge codebase so happy to be corrected), but in my head this is just "the spot homebridge stores all its stuff" not "the spot some user stores their homebridge stuff".
