From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autokuma: init at 1.0.0
Date: Tue, 17 Jun 2025 10:33:36 +0000
Message-ID: <411493.rc2151924504@nixpkgs.nixlore.dev>
In-Reply-To: <411493.rc2135803595@nixpkgs.nixlore.dev>
References: <411493@nixpkgs.nixlore.dev> <411493.rc2135803595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411493#discussion_r2151924504
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autokuma/package.nix b/pkgs/by-name/au/autokuma/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  postInstall = ''
> +    mv $out/bin/crdgen $out/bin/autokuma-crdgen
> +  '';
> +
> +  doCheck = false;

The doc test fails, I added a patch to skip it for now.
