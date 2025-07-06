From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonring: init at 0.0.950
Date: Sun, 06 Jul 2025 06:45:31 +0000
Message-ID: <422840.rc2188055781@nixpkgs.nixlore.dev>
In-Reply-To: <422840.patch.b30e1041cd20@nixpkgs.nixlore.dev>
References: <422840@nixpkgs.nixlore.dev> <422840.patch.b30e1041cd20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422840#discussion_r2188055781
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonring/package.nix b/pkgs/by-name/mo/moonring/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  # The `cat` bit is a hack suggested by whitelje (https://github.com/ethangreen-dev/lovely-injector/pull/66#issuecomment-2319615509)
> +  # to make it so that love will pick up Moonring as the game name.
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm444 $tmpdir3/moonring-6.png -t $out/share/icons
> +
> +    cat ${lib.getExe love} $patchedExe > $out/share/Moonring

Is this supposed to be an executable script? Prefer to use `writeShellApplication` or `writeShellScript`[`Bin`]
