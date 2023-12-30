From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.aiohttp-zlib-ng: 0.1.2 -> 0.1.3, python311Packages.zlib-ng: 0.2.0 -> 0.4.0
Date: Sat, 30 Dec 2023 01:54:31 +0000
Message-ID: <277197.rc1438456495@nixpkgs.nixlore.dev>
In-Reply-To: <277197.rc1438454669@nixpkgs.nixlore.dev>
References: <277197@nixpkgs.nixlore.dev> <277197.rc1438454669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277197#discussion_r1438456495
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-zlib-ng/default.nix b/pkgs/development/python-modules/aiohttp-zlib-ng/default.nix
> @@ -36,7 +34,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      aiohttp
>      zlib-ng
> -  ] ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform cpufeature) cpufeature;

I'm aware, that adding it broke aarch64-linux builds of home-assistant, because aarch64 cpus have no CPUID support.

This is because someone is not carefully testing their changes, and I'm increasingly annoyed by it.
