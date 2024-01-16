From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakersafetyd: init at 0.1.9
Date: Tue, 16 Jan 2024 11:25:42 +0000
Message-ID: <281305.rc1453294235@nixpkgs.nixlore.dev>
In-Reply-To: <281305.patch.1cded2d081b6@nixpkgs.nixlore.dev>
References: <281305@nixpkgs.nixlore.dev> <281305.patch.1cded2d081b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281305#discussion_r1453294235
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace speakersafetyd.service --replace "/usr" "$out"
> +    substituteInPlace Makefile --replace "target/release" "target/${rust.lib.toRustTargetSpec stdenv.hostPlatform}/$cargoBuildType"
> +  '';
> +
> +  installFlags = [
> +    "DESTDIR=${placeholder "out"}"

This'll work fine for this Makefile, but usually we want to avoid DESTDIR, because it generally means "install files to this directory, but if you compile in paths into your program, don't include the destdir prefix".

Would you mind doing e.g. `BINDIR=${placeholder "out"}/bin`, just so people reading this don't get used to the idea that using DESTDIR is the right thing to do in Nixpkgs in general?

BTW: environment variables are interpreted in Make flags, so it's possible to do e.g. `$(out)` instead of `${placeholder "out"}`, and that means things won't get weird if somebody tries to debug the package in a nix-shell, where placeholders aren't processed.
