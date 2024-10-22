From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 22 Oct 2024 01:12:34 +0000
Message-ID: <325037.rc1809713428@nixpkgs.nixlore.dev>
In-Reply-To: <325037.patch.ef039d09941e@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev> <325037.patch.ef039d09941e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#discussion_r1809713428
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -103,45 +105,27 @@ in
>          ++ lib.optionals cfg.createDatabaseLocally [ "postgresql.service" "miniflux-dbsetup.service" ];

The upstream `miniflux.service` already sets

```
After=network.target postgresql.service
```
https://github.com/miniflux/v2/blob/v2.2.0/packaging/systemd/miniflux.service#L12

`After=` is, to my best knowledge, not something you can reset/override, only append to.
Meaning, even if you try something like `after = [ "" "network.target" ]`, it will still depend on `postgresql.service`.

This renders the conditional partially useless.
