From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.google-adk: init at 1.4.2
Date: Thu, 26 Jun 2025 12:46:52 +0000
Message-ID: <419611.rc2168988078@nixpkgs.nixlore.dev>
In-Reply-To: <419611.rc2165928058@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev> <419611.rc2165928058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611#discussion_r2168988078
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-adk/default.nix b/pkgs/development/python-modules/google-adk/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRelaxDeps = [
> +    # project.toml lists requests 2.32.4 as required.

nah, in the file itself, kinda like what [`home-assistant` does](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix#L35), but in a more compact way, like `let requests' = requests.overridePythonAttrs {...}`, without the overlay-like shenanigans (I can't remember where it's used like that)
