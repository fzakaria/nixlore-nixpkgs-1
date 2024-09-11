From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binsider: init at 0.1.0
Date: Wed, 11 Sep 2024 16:42:28 +0000
Message-ID: <341193.rc1755154613@nixpkgs.nixlore.dev>
In-Reply-To: <341193.rc1755130690@nixpkgs.nixlore.dev>
References: <341193@nixpkgs.nixlore.dev> <341193.rc1755130690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341193#discussion_r1755154613
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binsider/package.nix b/pkgs/by-name/bi/binsider/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-+QgbSpiDKPTVdSm0teEab1O6OJZKEDpC2ZIZ728e69Y=";
> +  };
> +
> +  cargoHash = "sha256-lXYTZ3nvLrfEgo7AY/qSQYpXsyrdJuQQw43xREezNn0=";
> +
> +  # Tests need the executable in target/debug/
> +  preCheck = ''
> +    cargo build

That's what I tried first, but unfortunately the test looks for some debug symbols. I've submitted https://github.com/orhun/binsider/pull/11 upstream to be able to remove this `preCheck` in the future.
