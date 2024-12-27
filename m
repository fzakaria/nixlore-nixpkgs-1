From: "milas" <milas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Fri, 27 Dec 2024 16:39:22 +0000
Message-ID: <332296.rc1898614235@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1898614235
X-GitHub-Login: milas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,234 @@
> [...]
> +      default = "err";
> +      description = "The level to use when logging messages";
> +    };
> +
> +    rest = {
> +      listenAddress = lib.mkOption {
> +        type = lib.types.str;
> +        default = "::";

It looks like this should default to `127.0.0.1`. (Specifically, a localhost IP, and it appears that this is the convention throughout NixOS/nixpgs.)

The REST API works fine on IPv4 even though Matter comms themselves use IPv6.

(Users can still pass `::1` if they want to listen on IPv6 localhost instead or `::` as currently to listen on all.)
