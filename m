From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywalfox-native: fixup manifest installation
Date: Fri, 31 May 2024 15:38:28 +0000
Message-ID: <282408.rc1622604321@nixpkgs.nixlore.dev>
In-Reply-To: <282408.patch.f4724cf6d53f@nixpkgs.nixlore.dev>
References: <282408@nixpkgs.nixlore.dev> <282408.patch.f4724cf6d53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282408#discussion_r1622604321
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywalfox-native/package.nix b/pkgs/by-name/py/pywalfox-native/package.nix
> @@ -10,6 +10,21 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    };
> 
> +  postInstall = ''
> +    # Overwrite the original wrapper script with a new one that has the
> +    # appropriate executable paths.
> +    cat > $out/lib/${python3.libPrefix}/site-packages/pywalfox/bin/main.sh <<'EOF'
> +    #!${stdenv.shell}
> +      ${placeholder "out"}/bin/pywalfox start

```suggestion
      $out/bin/pywalfox start
```

It may be better if you override this script with `makeShellWrapper` directly.
