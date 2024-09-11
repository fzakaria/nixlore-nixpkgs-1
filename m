From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binsider: init at 0.1.0
Date: Wed, 11 Sep 2024 16:23:49 +0000
Message-ID: <341193.rc1755130690@nixpkgs.nixlore.dev>
In-Reply-To: <341193.patch.864ea663407b@nixpkgs.nixlore.dev>
References: <341193@nixpkgs.nixlore.dev> <341193.patch.864ea663407b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341193#discussion_r1755130690
X-GitHub-Login: DieracDelta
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

Does this need to be the debug executable? Would `mkdir -p target/debug && cp target/release/binsider target/debug/binsider` suffice? WDYT? Maybe that's too cursed to even consider 😅
