From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Fri, 21 Feb 2025 14:33:24 +0000
Message-ID: <383282.rc1965576850@nixpkgs.nixlore.dev>
In-Reply-To: <383282.patch.40f58bffcb4a@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.patch.40f58bffcb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1965576850
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/vhost-options.nix b/nixos/modules/services/web-servers/h2o/vhost-options.nix
> @@ -140,6 +138,54 @@ in
> [...]
> +              '';
> +            };
> +            useHost = mkOption {
> +              type = types.nullOr types.nonEmptyStr;
> +              default = null;
> +              description = ''
> +                An existing Let’s Encrypt certificate to use for this virtual
> +                host. This is useful if you have many subdomains and want to

Is this value a secret? This feels like a weird option to add (leaking secret to the store) if it is.

Don't Let's Encrypt certs expire quickly? This feels like it would be a pain for a user.
