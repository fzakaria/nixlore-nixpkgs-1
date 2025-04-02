From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.emojis: init at 0.7.0
Date: Wed, 02 Apr 2025 09:45:34 +0000
Message-ID: <390828.rc2024483055@nixpkgs.nixlore.dev>
In-Reply-To: <390828@nixpkgs.nixlore.dev>
References: <390828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390828#discussion_r2024483055
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "alexandrevicenzi";
> +    repo = "emojis";
> +    tag = "v${version}";
> +    hash = "sha256-rr/BM39U1j8EL8b/YojclI4h0NnOCdoMlecR/1f9ISg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pandoc

We are adding all of pandoc to the closure of a very small python package here, just to convert it's README from markdown to rst? (https://github.com/alexandrevicenzi/emojis/blob/master/Makefile#L15)

I don't think that README.rst will even show up in the output, so I'd suggest to remove this, unless there's a good reason to keep it.
