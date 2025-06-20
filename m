From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtensor-blas: init at 0.21.0
Date: Fri, 20 Jun 2025 21:44:07 +0000
Message-ID: <417857.rc2159695872@nixpkgs.nixlore.dev>
In-Reply-To: <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev> <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857#discussion_r2159695872
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    gtest
> +    xtensor
> +    xtl
> +  ];
> +  checkInputs = [
> +    ctestCheckHook

I don't think the hook is warranted here. It's rather new and is intended for easier skipping of ctest tests. I'd stick with the default stdenv's `checkPhase`. I think you can just remove it.

(For future reference, such hooks should go into `nativeCheckInputs`, since they run tools on the build platform.).
