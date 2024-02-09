From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/realm: init
Date: Fri, 09 Feb 2024 14:36:02 +0000
Message-ID: <284419.rc1484405827@nixpkgs.nixlore.dev>
In-Reply-To: <284419.rc1482987178@nixpkgs.nixlore.dev>
References: <284419@nixpkgs.nixlore.dev> <284419.rc1482987178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284419#discussion_r1484405827
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/realm.nix b/nixos/tests/realm.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  nodes.machine = { pkgs, ... }: {
> +    services.nginx = {
> +      enable = true;
> +      statusPage = true;
> +    };
> +    # realm need DNS resolv server to run or use config.dns.nameserver

It simply reads `resolv.conf`, should not normally encounter problems.
