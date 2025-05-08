From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Thu, 08 May 2025 00:56:01 +0000
Message-ID: <402555.rc2078724934@nixpkgs.nixlore.dev>
In-Reply-To: <402555.patch.5b7798d764fb@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev> <402555.patch.5b7798d764fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#discussion_r2078724934
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    ln -s $out/libexec/kraken2/kraken2 $out/bin
> +    ln -s $out/libexec/kraken2/kraken2-build $out/bin
> +    ln -s $out/libexec/kraken2/kraken2-inspect $out/bin
> +    ln -s $out/libexec/kraken2/k2 $out/bin
> +  '';

The scripts have some extra dependencies (i.e., wget) and expect the `libexec/kraken2` directory to be on the path.
It's probably most maintainable to wrap them all then to try and patch them individually, e.g.,:
```suggestion
  for file in $out/libexec/kraken2/* ; do
    if [ -x "$file"] ; then
      wrapProgram "$file" \
        --prefix PATH : $out/libexec/kraken2:${
          lib.makeBinPath [
            wget
            perl
          ] 
        }
      fi
    done
  '';
```
