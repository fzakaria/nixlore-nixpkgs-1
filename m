From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Sat, 26 Jul 2025 23:02:02 +0000
Message-ID: <422479.rc2233368495@nixpkgs.nixlore.dev>
In-Reply-To: <422479.rc2232865862@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev> <422479.rc2232865862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#discussion_r2233368495
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/miraie/package.nix b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [
> +    miraie-ac
> +    aiomqtt
> +  ];
> +
> +  pythonRemoveDeps = [ "asyncio" ];
> +
> +

Then you need to drop it from manifest.json. E.g. using a jq filter or a patch.

Please report this upstream. Home Assistant requires Python 3.13, there is no point in keeping this requirement.
