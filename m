From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Sat, 02 Dec 2023 18:05:14 +0000
Message-ID: <263214.rc1412848004@nixpkgs.nixlore.dev>
In-Reply-To: <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1412848004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "libdicom";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-9n0Gp9+fmTM/shgWC8zpwt1pic9BrvDubOt7f+ZDMeE=";
> +  };
> +
> +  buildInputs = [ uthash ];
> +
> +  nativeBuildInputs = [ meson ninja cmake pkg-config ];

Usually not meson, ninja and cmake are required. We can probably drop either cmake or ninja.
