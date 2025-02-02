From: "OleMussmann" <OleMussmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nps: init at 0.2.9
Date: Sun, 02 Feb 2025 20:44:06 +0000
Message-ID: <376969.rc1938575992@nixpkgs.nixlore.dev>
In-Reply-To: <376969.rc1938338071@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev> <376969.rc1938338071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969#discussion_r1938575992
X-GitHub-Login: OleMussmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +        exact     SEARCH_TERM (PACKAGE_NAME is exactly SEARCH_TERM)
> +    '';
> +    changelog = "https://github.com/OleMussmann/nps/releases/tag/v${version}";
> +    homepage = "https://github.com/OleMussmann/nps";
> +    license = lib.licenses.mit;
> +    mainProgram = "nps";
> +    maintainers = with lib.maintainers; [ olemussmann ];
> +    platforms = with lib.platforms; (darwin ++ linux);

What _could_ be platform specific, are terminal control codes for color output. `nps` will most likely run anywhere, but it might spit out weird control codes if [`termcolor`](https://docs.rs/crate/termcolor/latest) (the crate) can't handle the platform. I don't know how to test that without access to those platforms. [`ripgrep`](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/ri/ripgrep/package.nix) (which is a `nps` dependency and uses `termcolor`) targets:

- aarch64-darwin
- aarch64-linux
- i686-linux
- x86_64-darwin
- x86_64-linux

Related to this, the only reason why `windows` is excluded for `nps`, is that I can't check if tests need adjusting on that platform.
