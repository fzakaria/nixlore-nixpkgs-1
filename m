From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Tue, 26 Mar 2024 19:22:26 +0000
Message-ID: <296679.rc1539969716@nixpkgs.nixlore.dev>
In-Reply-To: <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1539969716
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,133 @@
> [...]
> +      createHome = true;
> +      description = "ownCloud Infinite Scale daemon user";
> +    };
> +
> +    users.groups.${cfg.group} = { };
> +
> +    systemd = {
> +      packages = [ pkgs.ocis-bin ];

This line is not necessary and incorrect. Referencing `${cfg.package}` in the ExecStart is sufficient.
