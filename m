From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Fri, 01 Aug 2025 10:16:02 +0000
Message-ID: <387158.rc2247576315@nixpkgs.nixlore.dev>
In-Reply-To: <387158.rc2246452451@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.rc2246452451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2247576315
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -2,38 +2,206 @@
> [...]
> +    pkgs.rubberband # 1.8.2 - https://breakfastquay.com/files/releases
> +    pkgs.speex # 1.2.1 - https://ftp.osuosl.org/pub/xiph/releases/speex
> +    pkgs.wavpack # 5.7.0 -https://www.wavpack.com/
> +  ];
> +  # TODO: Conditionally include per platform/system deps.
> +  # ++ (lib.optional stdenv.hostPlatform.isDarwin pkgs.wavpack)
> +  # ++ (lib.optional stdenv.hostPlatform.isDarwin pkgs.wavpack);
> +in

Packages specified via `pkgs.<name>` can't be overridden by changing the inputs of the package.
Something like
```nix
(freac.override {
	faac = pkgs.some-other-package;
	})
```
would not work, because the input `faac` isn't actually used as a dependency, because you are taking those packages directly from `pkgs` instead of the inputs where they should come from.
