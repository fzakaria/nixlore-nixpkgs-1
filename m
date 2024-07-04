From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add iroh service
Date: Thu, 04 Jul 2024 23:31:14 +0000
Message-ID: <324648.rc1666106975@nixpkgs.nixlore.dev>
In-Reply-To: <324648.patch.bc3957bfd7a4@nixpkgs.nixlore.dev>
References: <324648@nixpkgs.nixlore.dev> <324648.patch.bc3957bfd7a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324648#discussion_r1666106975
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
> @@ -0,0 +1,275 @@
> [...]
> +    # https://0pointer.net/blog/dynamic-users-with-systemd.html
> +
> +    # Define the systemd service.
> +    systemd.services.iroh = {
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "default.target" ];
> +
> +      path = [ "/run/wrappers" pkgs.iroh ];

why `"/run/wrappers"`?
