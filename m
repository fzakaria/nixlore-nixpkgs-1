From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Sat, 13 Apr 2024 12:26:26 +0000
Message-ID: <288644.rc1563992753@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1561300152@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1561300152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1563992753
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  # Disable vergen and manually set env
> +  postPatch = ''
> +    substituteInPlace zluda/build.rs \
> +      --replace-fail 'vergen(Config::default())' 'Some(())'
> +    # ZLUDA repository missing Cargo.lock: vosen/ZLUDA#43
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +  env.VERGEN_GIT_SHA = src.rev;

fixed in latest commit
