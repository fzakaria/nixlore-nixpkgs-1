From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 02 Nov 2023 05:12:47 +0000
Message-ID: <264331.rc1379603239@nixpkgs.nixlore.dev>
In-Reply-To: <264331.patch.ad277ea47e17@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.patch.ad277ea47e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1379603239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,394 @@
> [...]
> +      # want to use packages explicitly installed from Guix so we're putting it
> +      # first.
> +      environment.profiles = lib.mkBefore guixProfiles;
> +    }
> +
> +    (lib.mkIf cfg.publish.enable {
> +      # Take note this can be sandboxed with a non-root user. For now, it's not
> +      # possible because users created with DynamicUser=true doesn't have a

Then don't use DynamicUser? Or is anyway likely not a good choice for a daemon that stores lots of data.
