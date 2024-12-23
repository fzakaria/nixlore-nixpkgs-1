From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Mon, 23 Dec 2024 02:11:09 +0000
Message-ID: <350645.rc1895160717@nixpkgs.nixlore.dev>
In-Reply-To: <350645.patch.6091da47e56b@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.patch.6091da47e56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1895160717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pds.nix b/nixos/modules/services/web-apps/pds.nix
> @@ -0,0 +1,232 @@
> [...]
> +
> +        Use it to set values of `PDS_JWT_SECRET`, `PDS_ADMIN_PASSWORD`,
> +        and `PDS_PLC_ROTATION_KEY_K256_PRIVATE_KEY_HEX` secrets.
> +        You can generate initial values with
> +        ```
> +        nix-build -A pds.passthru.generateSecrets
> +        ./result/bin/generate-pds-secrets > secrets.env
> +        ```

Why not just write the commands here to execute? that would be way more transparent and easier to set up. Also right now those commands assume that you have a local nixpkgs checkout which is IMO not acceptable.
