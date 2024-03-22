From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: init at 1.0.1
Date: Fri, 22 Mar 2024 06:59:10 +0000
Message-ID: <297714.rc1535130039@nixpkgs.nixlore.dev>
In-Reply-To: <297714.patch.23af4313d27a@nixpkgs.nixlore.dev>
References: <297714@nixpkgs.nixlore.dev> <297714.patch.23af4313d27a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297714#discussion_r1535130039
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/devenv --set DEVENV_NIX ${devenv_nix} --prefix PATH ":" "$out/bin:${cachix}/bin"
> +  '';
> +}

Why is this lacking a meta section?
