From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Thu, 08 Feb 2024 22:02:22 +0000
Message-ID: <286172.rc1483641801@nixpkgs.nixlore.dev>
In-Reply-To: <286172.rc1482860878@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.rc1482860878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1483641801
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -1022,15 +1098,35 @@ in {
> [...]
> +    ++ (map (listener: {
> +      assertion = (listener.path == null) != (listener.bind_addresses == null);
> +      message = ''
> +        Listeners require either a UNIX domain socket `path` or `bind_addresses` for a TCP socket.
> +      '';
> +    }) cfg.settings.listeners)
> +    ++ (map (listener: {
> +      assertion = listener.path != null -> (listener.bind_addresses == null || listener.port == null || listener.tls == null);

Yeah, I really should sit down and focus on these conditions next time. Too much multitasking, unfortunately. Applied.
