From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geist-font: init at 1.1.0
Date: Mon, 30 Oct 2023 17:03:17 +0000
Message-ID: <264285.rc1376548970@nixpkgs.nixlore.dev>
In-Reply-To: <264285.rc1375915118@nixpkgs.nixlore.dev>
References: <264285@nixpkgs.nixlore.dev> <264285.rc1375915118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264285#discussion_r1376548970
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "geist-font";
> +    rev = version;
> +    hash = "sha256-WAzNsA80qhBvhutYoHTbp7QbcScNfGWBKIvOA3/ERlc=";
> +  };
> +
> +  postInstall = ''
> +    install -Dm444 packages/next/dist/fonts/geist-{mono,sans}/*.woff2 -t $out/share/fonts/woff2
> +  '';

I had a look in the documentation. It states no hard rules, but the wording seems to suggest that the pre- and post- hooks are only intended for packages where the default part of the install is already done by the `installPhase`, and downstream users that want to override the package. This package has no such default install action, and the main part of the install happens in `postInstall`.

https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases

> [...] However, typically one only wants to add some commands to a phase, e.g. by defining postInstall or preFixup, as skipping some of the default actions may have unexpected consequences.
>
> When overriding a phase, for example installPhase, it is important to start with runHook preInstall and end it with runHook postInstall, otherwise preInstall and postInstall will not be run. Even if you don’t use them directly, it is good practice to do so anyways for downstream users who would want to add a postInstall by overriding your derivation.

In any case, this makes the package less overridable. But I'll stop messing around here, and rather open a new PR with suggested additions to contributing.
