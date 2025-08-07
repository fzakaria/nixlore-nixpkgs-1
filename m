From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraSecrets option
Date: Thu, 07 Aug 2025 15:17:17 +0000
Message-ID: <394136.c3164639793@nixpkgs.nixlore.dev>
In-Reply-To: <394136@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136#issuecomment-3164639793
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently the supported mechanism for using secrets in the config.php is via the secretFile option, which exposes secrets via providing a single JSON file containing secrets in the same form as services.nextcloud.config.

Does that mean that agenix doesn't have a way to template secrets? The other variant (sops-nix) allows to do

```
{ config, ... }: {
  sops.templates.nextcloud-config-extra.content = builtins.toJSON {
    option = config.sops.placeholder.secret_value;
  };
}
```
