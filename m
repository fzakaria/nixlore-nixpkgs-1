From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Thu, 20 Mar 2025 11:44:20 +0000
Message-ID: <323382.rc2005439004@nixpkgs.nixlore.dev>
In-Reply-To: <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r2005439004
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "kcc";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-6zHUV4s1bOdARsTwNRxFM+s0p+6FLJhqJ9qG5BaBgas=";
> +  };
> +
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ] ++ [ qt6.qtbase ];
```
ofborg Darwin build fails without this
