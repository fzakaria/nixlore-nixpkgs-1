From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins.fifc: add required runtime dependencies, 0.1.1 -> 0.1.1-unstable-2024-04-07
Date: Sat, 11 May 2024 00:26:41 +0000
Message-ID: <310552.rc1597313652@nixpkgs.nixlore.dev>
In-Reply-To: <310552.patch.f5d5d36be9e8@nixpkgs.nixlore.dev>
References: <310552@nixpkgs.nixlore.dev> <310552.patch.f5d5d36be9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310552#discussion_r1597313652
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
> @@ -1,23 +1,37 @@
> [...]
>      repo = "fifc";
> -    rev = "v${version}";
> -    hash = "sha256-p5E4Mx6j8hcM1bDbeftikyhfHxQ+qPDanuM1wNqGm6E=";
> +    rev = "1bc301453f674ed21fac4979c65a9a4cb7f2af61";
> +    hash = "sha256-14ORfbl18UOB6UszBHx7NKxnLdiJxUG7gzrtt0ZriCg=";
>    };
>  
> +  propagatedUserEnvPkgs = with pkgs; [

I'm concerned that this will break the user's environment.
If they are already overriding these packages, or using BSD-derived commands on a system like darwin, for example, I wonder if there might be unintended effects.
