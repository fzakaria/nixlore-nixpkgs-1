From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Tue, 12 Mar 2024 13:29:31 +0000
Message-ID: <272895.rc1521469627@nixpkgs.nixlore.dev>
In-Reply-To: <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1521469627
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-access-server.nix b/nixos/modules/services/networking/wg-access-server.nix
> @@ -0,0 +1,118 @@
> [...]
> +    };
> +
> +    systemd.services.wg-access-server = {
> +      description = "WG access server";
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      script = ''

This works & probably not a blocker, but I still think patching the code to make it look for the UI assets in eg. `${placeholder "out"}` or similar would be better.

It would be less set-up & it would allow using this package standalone, without having to use NixOS or the module.
