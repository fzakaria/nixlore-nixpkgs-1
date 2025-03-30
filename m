From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Sun, 30 Mar 2025 10:17:06 +0000
Message-ID: <354032.rc2020116888@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2020116888
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/server.md b/nixos/modules/services/networking/netbird/server.md
> @@ -4,39 +4,57 @@ NetBird is a VPN built on top of WireGuard® making it easy to create secure pri
> [...]
> +
> +When using the proxy remember to set all public address options to use the proxy host instead of the instance itself. These include:
> +```nix
> +server.domain
> +management.settings.Signal.URI
> +relay.setting.NB_EXPOSED_ADDRESS
> +
> +```

This should rather be a list since its not a nix expression:

```suggestion
- `server.domain`
- `management.settings.Signal.URI`
- `relay.setting.NB_EXPOSED_ADDRESS`
```
