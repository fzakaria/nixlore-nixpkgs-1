From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 27 Apr 2025 00:39:25 +0000
Message-ID: <262427.rc2061884172@nixpkgs.nixlore.dev>
In-Reply-To: <262427.rc2061648962@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.rc2061648962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2061884172
X-GitHub-Login: fmoda3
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

I think that's definitely what this field is intending to do inside homebridge, so I'd be happy to change it.

But, I did name it this because it's passed to the `-U` or `--user-storage-path` argument of homebridge: https://github.com/homebridge/homebridge/blob/8a71b77332f943483dc9e723af91ef7921f4925b/src/cli.ts#L49.  Seems like, it's immediately set to a field `customStoragePath`, and then later stored as `storagePath` statically on the `User` object.
