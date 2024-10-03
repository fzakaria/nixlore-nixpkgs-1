From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdoutisatty: init at 1.0
Date: Thu, 03 Oct 2024 08:57:43 +0000
Message-ID: <345558.rc1785874772@nixpkgs.nixlore.dev>
In-Reply-To: <345558.rc1785398407@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev> <345558.rc1785398407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558#discussion_r1785874772
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    wrapProgram $out/bin/${finalAttrs.pname} \
> +      --prefix LD_LIBRARY_PATH : "$out/lib"
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = {
> +      ls-color = runCommand "${finalAttrs.pname}-ls-color" { } ''

This is interesting! However, I think `tty` mostly detects `stdin`; I couldn't actually get it to reliably determine whether `stdout` is a tty... For example, `faketty tty <&1 | less` prints `not a tty`, so I don't know how to proceed at the moment.
