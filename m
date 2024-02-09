From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/github-runners: remove single runner module, rework default name, add `noDefaultLabels`
Date: Fri, 09 Feb 2024 15:28:01 +0000
Message-ID: <284814.rc1484475247@nixpkgs.nixlore.dev>
In-Reply-To: <284814.rc1483120331@nixpkgs.nixlore.dev>
References: <284814@nixpkgs.nixlore.dev> <284814.rc1483120331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284814#discussion_r1484475247
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
> @@ -1,213 +1,250 @@
> [...]
> +            service will fail as soon as the registration token expired.
> +
> +            Changing this option triggers a new runner registration.
> +          '';
> +          default = false;
> +        };
> +
> +        user = mkOption {

Yes, you're right and I changed the systemd service configuration to not use a dynamic user if `user != null`. I also added a `group` option to complement the already existing `user` option.
