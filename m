From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Thu, 11 Apr 2024 16:26:29 +0000
Message-ID: <288644.rc1561300152@nixpkgs.nixlore.dev>
In-Reply-To: <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1561300152
X-GitHub-Login: Atemu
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

Nit: could you move this section further up? You usually order sections in mkDerivation according to some sensible order; patch happens before build.
