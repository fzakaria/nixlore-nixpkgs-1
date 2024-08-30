From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Fri, 30 Aug 2024 11:11:04 +0000
Message-ID: <333225.rc1738439184@nixpkgs.nixlore.dev>
In-Reply-To: <333225.rc1736707436@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.rc1736707436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1738439184
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    sha256 = "sha256-MowvgZsb4i0hsqQbOsPl0dbLxxW0J1KAqAz2xEQ+Yks=";
> +  };
> +
> +  # See https://github.com/NixOS/nixpkgs/issues/103325
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "poetry>=1.0.0" "poetry-core" \
> +      --replace "poetry.masonry.api" "poetry.core.masonry.api"

Upstream PR: https://gitlab.com/yaal/canaille/-/merge_requests/178
