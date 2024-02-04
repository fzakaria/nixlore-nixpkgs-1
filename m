From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Sun, 04 Feb 2024 12:56:55 +0000
Message-ID: <286172.rc1477308275@nixpkgs.nixlore.dev>
In-Reply-To: <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1477308275
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -992,6 +1025,17 @@ in {
>            by synapse in `services.matrix-synapse.settings.listeners` or in one of the workers!
>          '';
>        }
> +      {
> +        assertion = lib.all
> +          (
> +            listener:
> +              listener.path != null || (listener.bind_addresses != null && listener.port != null)

Maybe we should also add an assertion here to warn that listeners with both `path` and `bind_addresses` configured will only use the socket and not listen on TCP at all?
