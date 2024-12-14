From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sat, 14 Dec 2024 10:03:17 +0000
Message-ID: <353651.rc1885007802@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1884823824@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1884823824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1885007802
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,280 @@
> [...]
> +          Leave one of the two options unset or explicitly set them to `null`.
> +        '';
> +      }
> +    ];
> +
> +    # DynamicUser requires both user and group to exist or both not to exist.
> +    # If we're configured to run under a different user or group, ensure
> +    # the other default exists.

But to make it somewhat less confusing, I now always create the user if its set to the default user, and the group if its set to the default group, as this does not conflict with DynamicUser (which will remain set as it enables some more security options in systemd).
