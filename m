From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/munin: fix two issues with extraAutoPlugins
Date: Thu, 19 Oct 2023 01:52:54 +0000
Message-ID: <261544.rc1364783461@nixpkgs.nixlore.dev>
In-Reply-To: <261544.rc1363458405@nixpkgs.nixlore.dev>
References: <261544@nixpkgs.nixlore.dev> <261544.rc1363458405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261544#discussion_r1364783461
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
> @@ -83,14 +83,15 @@ let
> [...]
>    # Copy an entire tree of Munin plugins into a single directory in the Nix
> -  # store, with no renaming.
> -  # This is suitable for use with munin-node-configure --suggest, i.e.
> -  # munin.extraAutoPlugins.
> -  internManyPlugins = name: path:
> +  # store, with no renaming. The output is suitable for use with
> +  # munin-node-configure --suggest, i.e. munin.extraAutoPlugins.
> +  # Note that this flattens the input; this is intentional, as node-configure

Whoops, done. Thanks.
