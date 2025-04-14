From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-language-server: init at 0.3.4
Date: Mon, 14 Apr 2025 20:29:21 +0000
Message-ID: <398544.rc2042883250@nixpkgs.nixlore.dev>
In-Reply-To: <398544.patch.67ec6f7e3558@nixpkgs.nixlore.dev>
References: <398544@nixpkgs.nixlore.dev> <398544.patch.67ec6f7e3558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398544#discussion_r2042883250
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-language-server/package.nix b/pkgs/by-name/do/docker-language-server/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  vendorHash = "sha256-Odyc1pGp52f8S2bXT7v4Rpk2H3vxr+DghsNcFUVU62k=";
> +
> +  nativeCheckInputs = [
> +    docker
> +    gotestsum
> +  ];
> +
> +  checkPhase = ''

need to run hooks when overriding phases

https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases

> When overriding a phase, for example installPhase, it is important to start with runHook preInstall and end it with runHook postInstall, otherwise preInstall and postInstall will not be run. Even if you don’t use them directly, it is good practice to do so anyways for downstream users who would want to add a postInstall by overriding your derivation.
