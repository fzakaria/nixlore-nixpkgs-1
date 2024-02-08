From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/github-runners: remove single runner module, rework default name, add `noDefaultLabels`
Date: Thu, 08 Feb 2024 15:00:47 +0000
Message-ID: <284814.rc1483120331@nixpkgs.nixlore.dev>
In-Reply-To: <284814.patch.6d8391a3ce15@nixpkgs.nixlore.dev>
References: <284814@nixpkgs.nixlore.dev> <284814.patch.6d8391a3ce15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284814#discussion_r1483120331
X-GitHub-Login: aanderse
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

not related to this PR, but it jumped out at me again while looking at this...

the documentation is incorrect here - this service will *always* use a `DynamicUser`, even if you set a value here

can we possibly update the code to reflect the documentation, or the documentation to reflect the code? specifically if the user sets a value here then `DynamicUser` should be `false` **or** mention that if the user sets a value here there will still be a `DynamicUser`, but the dynamic user will have a name

i would very much appreciate if i could set a value in this option and actually have a real user instead of dynamic
