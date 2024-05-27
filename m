From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin, jellyfin-web: 10.9.1 -> 10.9.3, 10.9.2 -> 10.9.3
Date: Mon, 27 May 2024 08:52:46 +0000
Message-ID: <314775.rc1615726210@nixpkgs.nixlore.dev>
In-Reply-To: <314775.rc1615515042@nixpkgs.nixlore.dev>
References: <314775@nixpkgs.nixlore.dev> <314775.rc1615515042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314775#discussion_r1615726210
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
> @@ -1,41 +1,44 @@
> [...]
> -        darwinMinVersion = "10.15";
> -        darwinSdkVersion = "11.0";
> -      }
> +      overrideSDK stdenv
> +        {
> +          darwinMinVersion = "10.15";
> +          darwinSdkVersion = "11.0";
> +        }

> Fixed with `nixfmt-rfc-style`.

I'm not sure what tool are you talking about, (is it https://github.com/NixOS/nixfmt ? ) In either case, it's OK to use it if it is official, but I'd recommend apply it's changes in a dedicated commit. Also, I would recommend using 3 different commits for the updates, like I pushed to this PR. Together with the formatting commit, it will become:

```
jellyfin: 10.9.1 -> 10.9.3
jellyfin-web: use version from jellyfin, to avoid version mismatch
jellyfin-web: 10.9.2 -> 10.9.3
jellyfin: format with NixOS/nixfmt
jellyfin-web: format with NixOS/nixfmt
```
