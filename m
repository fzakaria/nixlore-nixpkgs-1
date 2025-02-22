From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gotify: init at 0.6.0
Date: Sat, 22 Feb 2025 16:16:34 +0000
Message-ID: <382608.rc1966547874@nixpkgs.nixlore.dev>
In-Reply-To: <382608.rc1957381874@nixpkgs.nixlore.dev>
References: <382608@nixpkgs.nixlore.dev> <382608.rc1957381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382608#discussion_r1966547874
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gotify/default.nix b/pkgs/development/python-modules/gotify/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "gotify";
> +  version = "0.6.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-R73AMyFDzVwlHihP+kh0Z0KcYkodQK77ATd09vTdS30=";
> +  };

Good news ! After more investigation, the problem wasn't the localhost networking at all. It was just that the tests didn't found the "gotify-server" binary and tried to download it online. I fixed it by symlinking the gotify binary at the correct location (and disabling tests on darwin because darwin is officially not supported)
