From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] echidna 2.2.6 + fix hevm on ghc98
Date: Sat, 25 Jan 2025 13:06:48 +0000
Message-ID: <376526.rc1929539846@nixpkgs.nixlore.dev>
In-Reply-To: <376526.rc1929536946@nixpkgs.nixlore.dev>
References: <376526@nixpkgs.nixlore.dev> <376526.rc1929536946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376526#discussion_r1929539846
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
> +      remove-references-to -t ${warp.out} "$out/bin/echidna"
> +      remove-references-to -t ${wreq.out} "$out/bin/echidna"
> +    ''
> +    # make slither-analyzer a runtime dependency
> +    + ''
> +      wrapProgram $out/bin/echidna \
> +        --set PATH ${

I guess you meant `--prefix`; one sec, let me fix locally then  push
