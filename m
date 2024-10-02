From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdoutisatty: init at 1.0
Date: Wed, 02 Oct 2024 23:43:50 +0000
Message-ID: <345558.rc1785398407@nixpkgs.nixlore.dev>
In-Reply-To: <345558.patch.577ab4198e26@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev> <345558.patch.577ab4198e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558#discussion_r1785398407
X-GitHub-Login: NickCao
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

Or we can use `tty -s` to simplify the test: https://stackoverflow.com/a/10022365
