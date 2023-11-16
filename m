From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-chilanka: init at 1.7
Date: Thu, 16 Nov 2023 14:41:49 +0000
Message-ID: <264555.rc1395814358@nixpkgs.nixlore.dev>
In-Reply-To: <264555.patch.e690006ede3a@nixpkgs.nixlore.dev>
References: <264555@nixpkgs.nixlore.dev> <264555.patch.e690006ede3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264555#discussion_r1395814358
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/smc-chilanka/default.nix b/pkgs/data/fonts/smc-chilanka/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make otf ${lib.optionalString truetype "ttf"}
> +
> +    runHook postBuild
> +  '';

```suggestion
  buildFlags = [ "otf" ] ++ lib.optional truetype "ttf";
```
