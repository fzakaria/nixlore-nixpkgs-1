From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: add CAP_NET_BIND_SERVICE when lighthouse node serves DNS
Date: Mon, 20 Jan 2025 05:09:48 +0000
Message-ID: <353665.rc1921803752@nixpkgs.nixlore.dev>
In-Reply-To: <353665.rc1921664471@nixpkgs.nixlore.dev>
References: <353665@nixpkgs.nixlore.dev> <353665.rc1921664471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353665#discussion_r1921803752
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -84,6 +84,24 @@ in
> [...]
> +                type = lib.types.bool;
> +                default = false;
> +                description = "Whether this lighthouse node should serve DNS.";
> +              };
> +
> +              lighthouse.dns.host = lib.mkOption {
> +                type = lib.types.str;
> +                default = "0.0.0.0";

I agree `localhost` is better as a "secure defaults" choice, so the default doesn't listen on public interfaces. The description may want a callout, though, or have an example value of some nebula address like "10.0.0.5".
