From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos: fix some remaining consequences of network-online.target dep fix
Date: Tue, 23 Jan 2024 01:52:48 +0000
Message-ID: <282795.rc1462635683@nixpkgs.nixlore.dev>
In-Reply-To: <282795.rc1462531439@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev> <282795.rc1462531439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795#discussion_r1462635683
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iodine.nix b/nixos/modules/services/networking/iodine.nix
> @@ -130,7 +130,12 @@ in
>          createIodineClientService = name: cfg:
>            {
>              description = "iodine client - ${name}";
> -            after = [ "network.target" ];
> +
> +            # Seems to save bad network state, breaking it if it is started too
> +            # early relative to the network.

I think this breakage might be new, but I absolutely don't understand why it is happening, given that it is resolved by depending on network-online.target.
