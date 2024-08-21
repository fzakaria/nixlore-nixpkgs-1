From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-config: init at 0.33.1
Date: Wed, 21 Aug 2024 01:43:04 +0000
Message-ID: <318459.rc1724177786@nixpkgs.nixlore.dev>
In-Reply-To: <318459.rc1724154754@nixpkgs.nixlore.dev>
References: <318459@nixpkgs.nixlore.dev> <318459.rc1724154754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318459#discussion_r1724177786
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildFlags = [ "pkg-config"];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 pkg-config -t $out/bin

The install rule of this project would cause it to attempt installing window cross-compiled binary. Installation for linux wasn't declared
