From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 01 Apr 2025 18:26:18 +0000
Message-ID: <392837.rc2023473734@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.307b5c72d7f5@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.307b5c72d7f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2023473734
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -0,0 +1,70 @@
> [...]
> +    users.users.cosmic-greeter = {
> +      description = "COSMIC login greeter user";
> +      isSystemUser = true;
> +      home = "/var/lib/cosmic-greeter";
> +      createHome = true;
> +      group = "cosmic-greeter";
> +    };
> +    # Setup PAM authentication for the `cosmic-greeter` user

Again this has nothing to do with the `cosmic-greeter` user and idk why this comment was changed when copy-pasting

This is the name of the PAM service that cosmic-greeter uses and so we must configure the service to be present (the PAM NixOS module handles most of the configuration as the user specifies elsewhere, we just provide the name here and have it handle the rest as cosmic-greeter has no special requirements)
