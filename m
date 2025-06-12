From: "emanueljg" <emanueljg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Thu, 12 Jun 2025 09:58:13 +0000
Message-ID: <407434.c2965957310@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2965957310
X-GitHub-Login: emanueljg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `NPM_TOKEN`: as you wrote yourself, it compromises the integrity of the nix store, since the system closure now contains a world-readable secret. How about passing such a secret through [nix.settings.extra-sandbox-paths](https://search.nixos.org/options?channel=25.05&show=nix.settings.extra-sandbox-paths&from=0&size=50&sort=relevance&type=packages&query=extra-sandbox-paths)? That way, we allow the user to pass it through with sops-nix or any similar secret management software (or simply writing to it yourself).

```nix
{ config, ... }: {
  sops.secrets.npm-token = { };
  nix.settings-extra-sandbox-paths = [ config.sops.secrets.npm-token.path ];
}
```
Though I'm not aware of how well-used this pattern is in the Nix ecosystem.
