From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs-cluster: init
Date: Wed, 06 Mar 2024 12:55:51 +0000
Message-ID: <292290.rc1514420550@nixpkgs.nixlore.dev>
In-Reply-To: <292290.patch.950324a23eaf@nixpkgs.nixlore.dev>
References: <292290@nixpkgs.nixlore.dev> <292290.patch.950324a23eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292290#discussion_r1514420550
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,133 @@
> [...]
> +      wantedBy = [ "default.target" ];
> +
> +      serviceConfig = {
> +        # "" clears exec list (man systemd.service -> execStart)
> +        ExecStart = [
> +          ""
> +          "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus} ${initFlags}"
> +        ];

```suggestion
        ExecStart =  "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus} ${initFlags}";
```

Not sure I fully understand why this wouldn't work, even having read the manpage?
