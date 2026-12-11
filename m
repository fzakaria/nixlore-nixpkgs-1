From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 11 Dec 2026 18:28:51 +0000
Message-ID: <579760.rc4892078352@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4723078584@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4723078584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4892078352
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -78,6 +78,83 @@ This can be achieved in two ways:
> [...]
> +  services.bar = {
> +    imports = [ ./bar.nix ];
> +    identity.sameUser = config.services.foo;
> +  };
> +}
> +```
> +
> +This works because the service manager (here: NixOS's systemd integration, `nixos/modules/system/service/systemd/identity.nix`) injects a built-in, read-only `absoluteServicePath` option on every service, turning each service configuration into a referenceable handle.

Sounds like my clanker is blind that all service managers can implement this.
