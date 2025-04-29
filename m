From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 29 Apr 2025 13:17:57 +0000
Message-ID: <397658.rc2066368735@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2066368735
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +    ''
> +      cmakeFlags="-S native/src -B native/src/build -D CVODE_INSTALL_DIR=${cvode}"
> +      cmakeConfigurePhase
> +      cmake --build native/src/build --config Release
> +    ''
> +    + lib.optionalString (enableRemoting && stdenv.isLinux) ''
> +      # The reproduction of build_remoting.py
> +      # NB: does not build due do to incorrect open(8) call

Put that comment near `broken = true;`.

```suggestion
    + lib.optionalString (enableRemoting && stdenv.isLinux) ''
```
