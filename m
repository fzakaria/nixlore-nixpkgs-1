From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shanggu-fonts: init at 1.020
Date: Thu, 11 Apr 2024 02:33:46 +0000
Message-ID: <303242.rc1560365480@nixpkgs.nixlore.dev>
In-Reply-To: <303242.patch.d8f6e7df5775@nixpkgs.nixlore.dev>
References: <303242@nixpkgs.nixlore.dev> <303242.patch.d8f6e7df5775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303242#discussion_r1560365480
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shanggu-fonts/package.nix b/pkgs/by-name/sh/shanggu-fonts/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    lib.attrsets.mapAttrsToList (name: value: ''
> +      7z x ${value} -o${name}
> +    '') source
> +  );
> +
> +  installPhase =
> +    ''
> +      mkdir -p $out/share/fonts/truetype

```suggestion
      runHook preInstall
      mkdir -p $out/share/fonts/truetype
```

and `runHook postInstall` afterwards.
