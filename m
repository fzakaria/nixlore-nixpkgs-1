From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] thorium: init at 126.0.6478.231
Date: Sun, 29 Dec 2024 05:06:42 +0000
Message-ID: <366956.rc1899063316@nixpkgs.nixlore.dev>
In-Reply-To: <366956.rc1898847498@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev> <366956.rc1898847498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956#discussion_r1899063316
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Chromium fork for Linux, Windows, MacOS, Android, and Raspberry Pi named after radioactive element No. 90.";
> +    homepage = "https://thorium.rocks/";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "thorium";

> I realize now that since the only output is `$out/Thorium.app` that the `mainProgram` attribute is unnecessary... i think?

That's not what I mean. It's a good idea to provide `meta.mainProgram` as a single-executable application, but to do so you need `$out/bin/thorium`. You can see the necessity of `bin/thorium` by running `nix run .#thorium` or by evaluating `lib.getExe pkgs.thorium`.

> > We can create a symbolic link for it during the `installPhase`.
> 
> I'm unsure what you mean by this too, could you elaborate? Apologies, I'm somewhat new to nix and nixpkgs.

A straightforward way to have `bin/thorium` is to create a [symbolic link](https://en.wikipedia.org/wiki/Symbolic_link) at `$out/bin/thorium` and point it to the path of the actual executable. You could do it in the `installPhase`. (We usually do it in `postInstall` if the `installPhase` is not overwritten.)
