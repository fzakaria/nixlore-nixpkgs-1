From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Sun, 09 Jun 2024 14:01:49 +0000
Message-ID: <299093.rc1632305581@nixpkgs.nixlore.dev>
In-Reply-To: <299093.rc1632301670@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev> <299093.rc1632301670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#discussion_r1632305581
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vz/vzic/package.nix b/pkgs/by-name/vz/vzic/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    tzdata
> +    glib
> +    libical
> +  ];

Ah, `libical` is only needed when running the tests: https://github.com/libical/vzic/blob/4a87e2bed237585cbcf209507d0b82c023113633/Makefile#L44-L50

Are there intentions to run the tests in a `doCheck`-enabled `checkPhase`? If so, then it should go to `checkInputs` instead. Otherwise, it can prolly be removed.
