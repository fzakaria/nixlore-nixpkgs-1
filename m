From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.emojis: init at 0.7.0
Date: Wed, 02 Apr 2025 11:55:04 +0000
Message-ID: <390828.rc2024671690@nixpkgs.nixlore.dev>
In-Reply-To: <390828.rc2024483055@nixpkgs.nixlore.dev>
References: <390828@nixpkgs.nixlore.dev> <390828.rc2024483055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390828#discussion_r2024671690
X-GitHub-Login: FliegendeWurst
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

nativeBuildInputs usually don't end up in the closure. You only need to fetch pandoc to build it, and usually you would get the cached version instead.
Though you are right that we should just remove the pandoc usage here.
