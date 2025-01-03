From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Fri, 03 Jan 2025 04:39:40 +0000
Message-ID: <370468.rc1901461005@nixpkgs.nixlore.dev>
In-Reply-To: <370468.patch.f554cb1b0d08@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev> <370468.patch.f554cb1b0d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#discussion_r1901461005
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    mkdir -p $out/{bin,lib}
> +    mv * $out/lib
> +    cat > $out/bin/$pname <<- EOF
> +    #!${stdenv.shell}
> +
> +    ${nodejs}/bin/node $out/lib/server.js \$@
> +    EOF
> +    chmod +x $out/bin/$pname

```suggestion
    makeWrapper "${getExe nodejs}" "$out/bin/sillytavern" \
      --add-flags "$out/lib/server.js"
```
