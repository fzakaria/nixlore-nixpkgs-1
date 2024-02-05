From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 16:36:30 +0000
Message-ID: <286172.rc1478532874@nixpkgs.nixlore.dev>
In-Reply-To: <286172.rc1478499443@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.rc1478499443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1478532874
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -1022,15 +1096,26 @@ in {
>            This is done by default unless you manually configure either of those settings.
>          '';
>        }
> -    ];
> +    ]
> +    ++ (map (listener: {
> +      assertion = listener.path == null || (listener.path != null && (listener.bind_addresses == null && listener.port == null && listener.tls == null));

Yes, they are. I reordered the conditions a bit and apparently failed to clean them up.
