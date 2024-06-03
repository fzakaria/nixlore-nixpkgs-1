From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywalfox-native: fixup manifest installation
Date: Mon, 03 Jun 2024 08:09:49 +0000
Message-ID: <282408.rc1623955564@nixpkgs.nixlore.dev>
In-Reply-To: <282408.rc1622604321@nixpkgs.nixlore.dev>
References: <282408@nixpkgs.nixlore.dev> <282408.rc1622604321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282408#discussion_r1623955564
X-GitHub-Login: tsandrini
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

@Aleksanaa Since the original `main.sh` directly calls `python pywalfox` (https://github.com/Frewacom/pywalfox-native/blob/master/pywalfox/bin/main.sh#L10) I'd need to write something along these lines

```nix
  postInstall = ''
    export PYWALFOX=$out/lib/${python3.libPrefix}/site-packages/pywalfox/

    chmod +x $PYWALFOX/bin/main.sh

    makeShellWrapper $PYWALFOX/bin/main.sh $out/bin/patched-main.sh \
      --prefix PATH : ${lib.makeBinPath [ (python3.withPackages [ self??? ]) ]}

    substituteInPlace $PYWALFOX/config.py \
      --replace "BIN_PATH_UNIX = os.path.join(APP_PATH, 'bin/main.sh')" \
      "BIN_PATH_UNIX = \"$out/bin/patched-main.sh\""

	# ....
  '';
```

which felt a bit overcomplicated and I am still not entirely sure how would I "correctly" handle the `self` reference. Hence why I opted to just replace the original script with a new one.

Also the point of the original `main.sh` is to just run `pywalfox start` but ensure it works on different setups (under root, macos, etc..), however, in nix we have all the paths under our control, which is why I feel like the original `main.sh` in not really needed and we can replace it with our one instead of wrapping it, which just brings unnecessary patching on our side.
