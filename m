From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 16:12:56 +0000
Message-ID: <286172.rc1478500048@nixpkgs.nixlore.dev>
In-Reply-To: <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1478500048
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -1022,15 +1096,26 @@ in {
> [...]
> +    ++ (map (listener: {
> +      assertion = listener.path == null || (listener.path != null && (listener.bind_addresses == null && listener.port == null && listener.tls == null));
> +      message = ''
> +        Listener configured with UNIX domain socket (${toString listener.path}) ignores options `bind_addressees`, `port` and `tls`.
> +      '';
> +    }) cfg.settings.listeners)
> +    ++ (map (listener: {
> +      assertion = listener.path == null || (listener.path != null && listener.type == "http");

And this one too?
