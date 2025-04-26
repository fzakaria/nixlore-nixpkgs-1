From: "jeantil" <jeantil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sat, 26 Apr 2025 06:07:21 +0000
Message-ID: <332296.rc2061190201@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2061190201
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,234 @@
> [...]
> +        default = "::";
> +        description = "The address on which to listen for REST API requests";
> +        example = "::";
> +      };
> +
> +      listenPort = lib.mkOption {
> +        type = lib.types.port;
> +        default = 8081;

It might be worth noting in the description that running the agent on a different port than the default one will result in a broken topology screen ( the topology screen of the web ui loads the information directly from the agent and the 8081 is currently [hardcoded there](https://github.com/openthread/ot-br-posix/issues/2823) )
