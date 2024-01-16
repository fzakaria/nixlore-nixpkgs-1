From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakersafetyd: init at 0.1.9
Date: Tue, 16 Jan 2024 11:55:54 +0000
Message-ID: <281305.rc1453325174@nixpkgs.nixlore.dev>
In-Reply-To: <281305.rc1453294235@nixpkgs.nixlore.dev>
References: <281305@nixpkgs.nixlore.dev> <281305.rc1453294235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281305#discussion_r1453325174
X-GitHub-Login: yu-re-ka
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

I was hoping to avoid setting all the *DIR parameters, but that seems like a good reason to not use DESTDIR.

Done
