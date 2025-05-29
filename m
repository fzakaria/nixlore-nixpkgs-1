From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Thu, 29 May 2025 07:44:49 +0000
Message-ID: <411530.rc2113408117@nixpkgs.nixlore.dev>
In-Reply-To: <411530.rc2113388930@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.rc2113388930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2113408117
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/encrypted-dns-server.nix b/nixos/tests/encrypted-dns-server.nix
> @@ -0,0 +1,35 @@
> [...]
> +          };
> +        };
> +      };
> +    };
> +
> +    testScript = ''
> +      server.wait_for_unit("encrypted-dns-server")
> +      server.wait_until_succeeds("ss --numeric --processes --listening | grep -q ${toString dnscryptServicePort}")

Fixed! Thank you! (Self-Guidance by prior art has some statistical chance to end up with a bad/outdated code.)
