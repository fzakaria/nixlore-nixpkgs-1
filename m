From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serenityos-emoji-font: init at 0-unstable-2025-05-31
Date: Sat, 28 Jun 2025 07:00:45 +0000
Message-ID: <407778.rc2173151283@nixpkgs.nixlore.dev>
In-Reply-To: <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
References: <407778@nixpkgs.nixlore.dev> <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407778#discussion_r2173151283
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serenityos-emoji-font/package.nix b/pkgs/by-name/se/serenityos-emoji-font/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  nativeBuildInputs = [ pixart2svg ];
> +
> +  buildInputs = with python3Packages; [
> +    imageio
> +    nanoemoji
> +    numpy
> +  ];

`buildInputs` is for dependencies that are needed at runtime, things needed during building should be moved into `nativeBuildInputs`. [More info](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies). I recommend setting `strictDeps = true` in your derivations to catch issues like this.
```suggestion
  strictDeps = true;

  nativeBuildInputs =
    [ pixart2svg ]
    ++ (with python3Packages; [
      imageio
      nanoemoji
      numpy
    ]);
```
