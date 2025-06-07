From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at 1.4.3
Date: Sat, 07 Jun 2025 20:31:34 +0000
Message-ID: <414010.rc2134138470@nixpkgs.nixlore.dev>
In-Reply-To: <414010.patch.ffbd6bdb409c@nixpkgs.nixlore.dev>
References: <414010@nixpkgs.nixlore.dev> <414010.patch.ffbd6bdb409c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414010#discussion_r2134138470
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pillow
> +  ];
> +
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}") # prevent double wrapping
> +  '';

Nit:
```suggestion
  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
```
Should probably use the list syntax here
