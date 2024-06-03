From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules: improve cross-compilation support
Date: Mon, 03 Jun 2024 17:58:40 +0000
Message-ID: <270242.rc1624852412@nixpkgs.nixlore.dev>
In-Reply-To: <270242.rc1623652328@nixpkgs.nixlore.dev>
References: <270242@nixpkgs.nixlore.dev> <270242.rc1623652328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270242#discussion_r1624852412
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -252,6 +252,16 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
> [...]
>  
> +  # For Ruby-generated binstubs, shebang paths are already in Nix store but for
> +  # ruby used to build the package. Update them to match the host system. Note
> +  # that patchShebangsAuto ignores scripts where shebang line is already in Nix
> +  # store.
> +  fixupPhase = attrs.fixupPhase or ''
> +    runHook preFixup
> +    patchShebangs --update --host $out/${ruby.gemPath}/bin

> bunlder

Uh, I assume *builder* since I can build `pkgsCross.gnu64.bundler`? See also https://github.com/NixOS/nixpkgs/pull/270242#issuecomment-2142433150

I’m not really sure what is the build failure you are referring to. That said, yes, probably a good idea to check whether the directory exists to avoid adding noise to the logs.
