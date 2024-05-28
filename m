From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin, jellyfin-web: 10.9.1 -> 10.9.3, 10.9.2 -> 10.9.3
Date: Tue, 28 May 2024 05:07:05 +0000
Message-ID: <314775.rc1616587861@nixpkgs.nixlore.dev>
In-Reply-To: <314775.rc1615515042@nixpkgs.nixlore.dev>
References: <314775@nixpkgs.nixlore.dev> <314775.rc1615515042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314775#discussion_r1616587861
X-GitHub-Login: Nanotwerp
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

> OK, not a big deal. It'd still be nice if you'd share (ideally in the commit message text), exactly what tool did you use to format the expression, I'm still not sure which one it is.

In the outdated version of my branch, I was using `nixpkgs-fmt`. I'm now using `nixfmt-rfc-style`, which is the package name for the current, [`RFC 166`](https://github.com/NixOS/nixfmt/issues/153)-compliant, version of `nixfmt`. I edited the PR message to explain that I formatted `jellyfin`'s `default.nix`, and that `jellyfin-web`'s `web.nix` was already formatted in this manner, so it didn't need to be formatted.
