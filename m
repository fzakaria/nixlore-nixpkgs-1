From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/traefik: use formats.toml to generate config
Date: Sun, 25 Feb 2024 22:16:03 +0000
Message-ID: <291432.c1963079806@nixpkgs.nixlore.dev>
In-Reply-To: <291432@nixpkgs.nixlore.dev>
References: <291432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291432#issuecomment-1963079806
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I had this in my config before:

```nix
{
  services.traefik.staticConfigOptions.entryPoints.foo = 
    config.services.traefik.staticConfigOptions.entryPoints.foobar //
    { address = ":1234"; };
}
```

which seems to cause an infinite recursion with `pkgs.formats.toml` :thinking: 

Edit: Seems like this is a consequence of `pkgs.formats.toml` using `attrsOf` instead of `lazyAttrsOf` before
