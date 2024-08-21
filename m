From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:11:52 +0000
Message-ID: <336097.rc1725365164@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725365164
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/utils.nix b/pkgs/applications/editors/lapce/utils.nix
> @@ -0,0 +1,80 @@
> [...]
> +          curl
> +          cacert
> +        ];
> +        phases = [ "installPhase" ];
> +        installPhase = ''
> +          url="$(curl ${url})"
> +          curl -L "$url" -o "$out"
> +        '';

Add missing install hooks (same for 2nd one)
```suggestion
        installPhase = ''
          runHook preInstall

          url="$(curl ${url})"
          curl -L "$url" -o "$out"

          runHook postInstall
        '';
```
