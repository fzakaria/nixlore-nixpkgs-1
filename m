From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Wed, 25 Oct 2023 20:20:19 +0000
Message-ID: <263214.rc1372283656@nixpkgs.nixlore.dev>
In-Reply-To: <263214.rc1372242501@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.rc1372242501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1372283656
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "libdicom";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "9n0Gp9+fmTM/shgWC8zpwt1pic9BrvDubOt7f+ZDMeE=";
> +  };
> +
> +  buildInputs = [ uthash ];
> +
> +  nativeBuildInputs = [ meson ninja cmake check pkg-config ];

I tested your change but it seems that check is required for the configure phase to not fail. Maybe some other nix tricks are required to compile and run tests. For now I opted to to simply remove the check dependency and disable the tests build.
