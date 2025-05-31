From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.ossapi: init at 5.2.1
Date: Sat, 31 May 2025 02:29:42 +0000
Message-ID: <412122.rc2117070420@nixpkgs.nixlore.dev>
In-Reply-To: <412122.patch.bb94f544b050@nixpkgs.nixlore.dev>
References: <412122@nixpkgs.nixlore.dev> <412122.patch.bb94f544b050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412122#discussion_r2117070420
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osrparse/default.nix b/pkgs/development/python-modules/osrparse/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  optional-dependencies = {
> +    dev = [ hypothesis ];
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.dev;

optional-dep's shouldn't effect the eval/build. If its needed for the check, just add it to the check, please
