From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gotify: init at 0.6.0
Date: Sun, 27 Apr 2025 14:55:59 +0000
Message-ID: <382608.rc2062649726@nixpkgs.nixlore.dev>
In-Reply-To: <382608.patch.96945e6d111f@nixpkgs.nixlore.dev>
References: <382608@nixpkgs.nixlore.dev> <382608.patch.96945e6d111f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382608#discussion_r2062649726
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gotify/default.nix b/pkgs/development/python-modules/gotify/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ln -s "${gotify-server}/bin/server" ./tests/test-server/gotify-linux-386
> +    ln -s "${gotify-server}/bin/server" ./tests/test-server/gotify-linux-amd64
> +    ln -s "${gotify-server}/bin/server" ./tests/test-server/gotify-linux-arm-7
> +    ln -s "${gotify-server}/bin/server" ./tests/test-server/gotify-linux-arm64
> +  '';
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook

Half the tests require `pytest-asyncio`, please provide it.
