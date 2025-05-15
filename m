From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 15 May 2025 20:08:41 +0000
Message-ID: <406725.rc2091886981@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2091830359@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2091830359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2091886981
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    security.wrappers.ip = {
> +      owner = "root";
> +      group = nordvpn;
> +      source = "${pkgs.iproute2}/bin/ip";
> +      capabilities = "cap_net_admin+eip";
> +      permissions = "u+rx,g+rx";
> +    };

ah this is not required, will remove and force push
