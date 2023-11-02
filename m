From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 02 Nov 2023 10:25:07 +0000
Message-ID: <264331.rc1379891939@nixpkgs.nixlore.dev>
In-Reply-To: <264331.rc1379600000@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.rc1379600000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1379891939
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,394 @@
> [...]
> +      users.users = guixBuildUsers cfg.nrBuildUsers;
> +      users.groups.${cfg.group} = { };
> +
> +      # In case the user wants the subtitute server to advertise to the local
> +      # network with the '--advertise' flag ('guix publish --advertise') and
> +      # make use of the autodiscovery of the build daemon with '--discover=yes'
> +      # ('guix-daemon --discover=yes').
> +      services.avahi.enable = lib.mkDefault true;

Guix uses Avahi (through guile-avahi) for the autodiscovery and advertising of the substitute server in the local network.

Updated the comment above it which is pretty bad (now that I re-read it).
