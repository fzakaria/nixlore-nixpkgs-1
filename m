From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Wed, 04 Dec 2024 06:33:42 +0000
Message-ID: <357229.c2516314635@nixpkgs.nixlore.dev>
In-Reply-To: <357229@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#issuecomment-2516314635
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank for you detailed review.

1. I have changed `lib.optionalAttrs` to `lib.mkIf`.
2. I’ve made the `root` option force, similar to anuko-time-tracker how handles it, 

https://github.com/NixOS/nixpkgs/blob/7422541d0c4cea14d5f63cd746165f6769dfc709/nixos/modules/services/web-apps/anuko-time-tracker.nix#L322-L337

which resulted in an error:

```
The option `nodes.machine.services.nginx.virtualHosts.kanboard.root` is defined both null and not null,
```
