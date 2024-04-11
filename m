From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Thu, 11 Apr 2024 21:23:57 +0000
Message-ID: <288644.rc1561763942@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1561300152@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1561300152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1561763942
X-GitHub-Login: SomeoneSerge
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

@errnoh cf. the order of phases in the manual[^1], same as in the generic builder: https://github.com/NixOS/nixpkgs/blob/1049436671de4eab7ccd3682d33cdc087232c81d/pkgs/stdenv/generic/setup.sh#L1601-L1604

The customary "sensible order" of arguments to `mkDerivation` is by phases these arguments are most relevant to.


[^1]: https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases
