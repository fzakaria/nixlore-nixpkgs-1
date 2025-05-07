From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Wed, 07 May 2025 14:19:33 +0000
Message-ID: <404903.rc2077747383@nixpkgs.nixlore.dev>
In-Reply-To: <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev> <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#discussion_r2077747383
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gy/gysmo/package.nix b/pkgs/by-name/gy/gysmo/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "gysmo";
> +    rev = "v${version}";
> +    sha256 = "ucDcEygh315yD999z6W+kqNBZLj0lGuxZUYjSkOhcJw=";
> +  };
> +
> +  buildInputs = [ go ];
> +
> +  buildPhase = ''

Add `runHook preBuild`, `runHook postBuild`, `runHook preInstall`, `runHook postInstall` hooks was a good pattern, as they will facilitate user overriding
