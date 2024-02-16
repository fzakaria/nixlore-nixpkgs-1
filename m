From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tritty: init at 1.0+12
Date: Fri, 16 Feb 2024 09:00:51 +0000
Message-ID: <289098.rc1492157261@nixpkgs.nixlore.dev>
In-Reply-To: <289098.rc1491927240@nixpkgs.nixlore.dev>
References: <289098@nixpkgs.nixlore.dev> <289098.rc1491927240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289098#discussion_r1492157261
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tritty/package.nix b/pkgs/by-name/tr/tritty/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      tritty ("trickle tty") spawns an interactive subterminal with very low throughput. It simulates the experience of using a terminal over a slow connection.
> +
> +      This is useful for testing the robustness and efficiency of terminal applications. It can uncover problems such as excessive redraws of progress bars, or other inefficient use of the terminal.
> +
> +      Note that upstream names the package "trickle", but that name was already taken by another package in Nixpkgs.
> +    '';
> +    # Arguably upstream would pick trickle as the main program, but we can't name it that; see longDescription.
> +    # So we pick tritty as the main program instead, for a consistent experience.

> It would create a collision, regardless of `mainProgram`.

Thanks for clarifying, @roberth.

> I prefer not to make up new names, but otherwise I have no strong opinion.

Fair enough 🙂

> Unfortunately the makefile did not anticipate doing a single command only.

Would you find calling the [`trickle` and `tritty` Makefile targets](https://github.com/sjmulder/trickle/blob/master/Makefile#L31-L35) via `makeTarget` and installing the manpage and resulting binary in custom and `installPhase` acceptable?

E.g. for `…/trickle/package.nix`:
```nix
makeTarget = "trickle";

installPhase = ''
  runHook preInstall
  install -Dm755 -t "$out/bin" trickle
  installManPage trickle.1
  runHook postInstall
```

and for `…/tritty/package.nix`:
```nix
makeTarget = "tritty";

installPhase = ''
  runHook preInstall
  install -Dm755 -t "$out/bin" tritty
  installManPage tritty.1
  runHook postInstall
```

> I'm inclined to keep it simple until someone actually encounters the issue and raises it.

That seems reasonable to me.
