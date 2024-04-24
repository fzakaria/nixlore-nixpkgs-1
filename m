From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: Remove Qt dependency
Date: Wed, 24 Apr 2024 13:43:45 +0000
Message-ID: <306407.rc1577921155@nixpkgs.nixlore.dev>
In-Reply-To: <306407.patch.45c85e2b1d6d@nixpkgs.nixlore.dev>
References: <306407@nixpkgs.nixlore.dev> <306407.patch.45c85e2b1d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306407#discussion_r1577921155
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
> @@ -63,23 +71,26 @@ mkDerivation rec {
> [...]
>    prefixKey = "PREFIX=";
>    sconsFlags = [
>      "DEBUG=False"
>      "ENABLE_ALL=True"
>      "BUILD_TESTS=True"
>      "WILL_DEAL_WITH_XDG_MYSELF=True"
> -    "BUILD_MIXER=True"
> +    "BUILD_MIXER=${if withMixer then "True" else "False"}"

Ideally, we would only build the mixer in the `mixer` package but it is not easy to prevent libffado from building.

And the mixer will try to launch `ffado-dbus-server` so we would need to be able to specify path to it from the libffado prefix.
