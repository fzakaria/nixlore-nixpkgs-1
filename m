From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 08:18:21 +0000
Message-ID: <381975.rc1955724952@nixpkgs.nixlore.dev>
In-Reply-To: <381975.rc1955717700@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.rc1955717700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1955724952
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -54,6 +61,29 @@ python3Packages.buildPythonPackage rec {
> [...]
> +  installTargets = [
> +    "umu-dist"
> +    "umu-docs"
> +    "umu-launcher"
> +    "umu-delta"
> +    "umu-install"
> +    "umu-launcher-install"
> +    "umu-delta-install"

Upstream say these should always be targeted, regardless of `withDeltaUpdates`:

> > > No, umu-delta-install should not be conditional with withDeltaUpdates.
> > 
> > 
> > To clarify, **both** `umu-delta` and `umu-delta-install` should always be installed, regardless of `withDeltaUpdates`?
> > If so, this should be resolved.
> 
> Yes, both of those targets are required regardless of withDeltaUpdates.

https://github.com/Open-Wine-Components/umu-launcher/pull/345#issuecomment-2626424475
