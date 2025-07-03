From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tenacity: add darwin support
Date: Thu, 03 Jul 2025 13:48:40 +0000
Message-ID: <421896.rc2182847957@nixpkgs.nixlore.dev>
In-Reply-To: <421896.patch.aa1f0203701a@nixpkgs.nixlore.dev>
References: <421896@nixpkgs.nixlore.dev> <421896.patch.aa1f0203701a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421896#discussion_r2182847957
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
> @@ -56,31 +58,56 @@ stdenv.mkDerivation rec {
> [...]
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir $out/{bin,Applications}
> +    mv $out/{,Applications/}Tenacity.app
> +
> +    # Symlinking the binary is insufficient as it would be unable to
> +    # find the bundle resources
> +    cat << EOF > "$out/bin/tenacity"
> +    #!${stdenvNoCC.shell}

No need to.

```
nix-repl> stdenv.shell == stdenvNoCC.shell
true
```
