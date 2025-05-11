From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wfview: init at 2.10, {libsForQt5,kdePackages}.qcustomplot: init at 2.1.1
Date: Sun, 11 May 2025 22:25:07 +0000
Message-ID: <404699.rc2083636236@nixpkgs.nixlore.dev>
In-Reply-To: <404699.patch.1a270ec36ca5@nixpkgs.nixlore.dev>
References: <404699@nixpkgs.nixlore.dev> <404699.patch.1a270ec36ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404699#discussion_r2083636236
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qcustomplot/default.nix b/pkgs/development/libraries/qcustomplot/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  buildInputs = [ qtbase ];
> +
> +  nativeBuildInputs = [
> +    qmake
> +  ];

```suggestion
  nativeBuildInputs = [
    qmake
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    fixDarwinDylibNames
  ];
```

Doesn't work without fixing `libqcustomplot.2.1.1.dylib` on darwin.
