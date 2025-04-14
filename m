From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keepassxc: move to by-name, modernize, fix build on darwin
Date: Mon, 14 Apr 2025 20:18:30 +0000
Message-ID: <398600.rc2042870428@nixpkgs.nixlore.dev>
In-Reply-To: <398600.patch.10303baef489@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev> <398600.patch.10303baef489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600#discussion_r2042870428
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -77,18 +77,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        );
> +      in
> +      ''
> +        make test ARGS+="-E '${disabledTests}' --output-on-failure"
> +
> +        runHook postCheck
> +      ''
> +    );

I'd use a `let ... in` block _before_ the string, rather than in the middle of it.

```suggestion
    let
      disabledTests = [
        # flaky
        "testcli"
        "testgui"
      ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
        # QWidget: Cannot create a QWidget without QApplication
        "testautotype"
        "testkdbx4"
      ];
    in
    ''
      runHook preCheck

      export LC_ALL="en_US.UTF-8"
      export QT_QPA_PLATFORM=offscreen
      export QT_PLUGIN_PATH="${libsForQt5.qtbase.bin}/${libsForQt5.qtbase.qtPluginPrefix}"
      make test ARGS+="-E '${lib.concatStringsSep "|" disabledTests}' --output-on-failure"

      runHook postCheck
    ''
