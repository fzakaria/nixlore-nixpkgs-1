From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Tue, 11 Mar 2025 11:06:02 +0000
Message-ID: <388953.rc1988992325@nixpkgs.nixlore.dev>
In-Reply-To: <388953.patch.75545814743d@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev> <388953.patch.75545814743d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#discussion_r1988992325
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -234,6 +231,19 @@ let
> [...]
> +                # QUIC, if used, will duplicate the TLS over TCP directive, but
> +                # append some extra QUIC-related settings
> +                listen =
> +                  [ baseListen ]
> +                  ++ lib.optional
> +                    ((builtins.isBool value.tls.quic && value.tls.quic != false) || builtins.isAttrs value.tls.quic)
> +                    (
> +                      baseListen // (if value.tls.quic == true then { type = "quic"; } else { inherit (value.tls) quic; })

could this be `if value.tls.quic`?
