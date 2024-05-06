From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-passbolt-cli: init at 0.3.1
Date: Mon, 06 May 2024 15:15:10 +0000
Message-ID: <304480.rc1591162076@nixpkgs.nixlore.dev>
In-Reply-To: <304480.patch.286e12521862@nixpkgs.nixlore.dev>
References: <304480@nixpkgs.nixlore.dev> <304480.patch.286e12521862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304480#discussion_r1591162076
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-passbolt-cli/package.nix b/pkgs/by-name/go/go-passbolt-cli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D $GOPATH/bin/go-passbolt-cli $out/bin/passbolt
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''

This will break cross compilation. See https://github.com/NixOS/nixpkgs/issues/308283. The simplest way here is adding `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`
