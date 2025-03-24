From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xpra: html5 + systemd support
Date: Mon, 24 Mar 2025 22:41:56 +0000
Message-ID: <392598.rc2011021552@nixpkgs.nixlore.dev>
In-Reply-To: <392598.patch.2c7ec001e760@nixpkgs.nixlore.dev>
References: <392598@nixpkgs.nixlore.dev> <392598.patch.2c7ec001e760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392598#discussion_r2011021552
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [
> +    python3
> +    uglify-js
> +  ];
> +
> +  installPhase = "python $src/setup.py install $out /share/xpra/www /share/xpra/www";
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

Why not building with `python3Packages.buildPythonApplication`?

If you do go for a custom install phase, please change to:
```nix
installPhase = ''
  runHook preCheck

  ...

  runHook postCheck
'';
```
