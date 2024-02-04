From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Sun, 04 Feb 2024 19:02:33 +0000
Message-ID: <286172.rc1477422518@nixpkgs.nixlore.dev>
In-Reply-To: <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1477422518
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -992,6 +1025,17 @@ in {
> [...]
> +          (
> +            listener:
> +              listener.path != null || (listener.bind_addresses != null && listener.port != null)
> +          ) cfg.settings.listeners;
> +        message = ''
> +          Listener configurations require either `bind_addresses` and `port` for TCP sockets,
> +          or `path` for UNIX domain sockets.
> +        '';

It's perhaps a little easier to generate one assertion for each listener and then dump the `path` & `bind_addresses` into the message. That probably makes it easier to spot the bogus listener.
