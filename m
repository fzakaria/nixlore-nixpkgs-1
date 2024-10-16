From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Wed, 16 Oct 2024 19:23:08 +0000
Message-ID: <348149.rc1803674214@nixpkgs.nixlore.dev>
In-Reply-To: <348149.patch.28706f247930@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.patch.28706f247930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1803674214
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -0,0 +1,305 @@
> [...]
> +        ''target_cxx="${stdenv.cc.targetPrefix}c++"''
> +        ''target_ar="${stdenv.cc.targetPrefix}ar"''
> +      ];
> +    in
> +    ''
> +      runHook preConfigure
> +
> +      gn --root=. gen --check --fail-on-unused-args out ${

tiny optional nit: nixpkgs already has gn build hooks (https://github.com/NixOS/nixpkgs/blob/6ced9c6711a42e6b1195384709c4af2f79ea7893/pkgs/development/tools/build-managers/gn/setup-hook.sh#L11), so you could use the standard buildPhase and just set `gnFlags` to what is in `configureArguments`
