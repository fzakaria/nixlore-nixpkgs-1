From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Thu, 08 May 2025 20:35:46 +0000
Message-ID: <404027.rc2080428094@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2075850129@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2075850129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2080428094
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,134 @@
> [...]
> +    runHook preInstall
> +
> +    for f in script_omni_*; do
> +      patchShebangs $f
> +    done
> +
> +    #mkdir -p $out/share/postgresql/extension
> +    cmake --build . --target install_extensions

So I think the problem here is that you're overriding the `installPhase` - and thus you're not taking `installFlags` into account, which are set in `postgresqlBuildExtension.nix`.

Instead, I tried the following:

```nix
  preInstall = ''
    patchShebangs script_omni*
  '';

  # https://github.com/omnigres/omnigres?tab=readme-ov-file#building--using-extensions
  installTargets = [ "install_extensions" ];
```

(note, that I had to change `script_omni_*` to `script_omni*` to get past another error first)

Unfortunately, no luck here. The build system doesn't seemt to take `DESTDIR` into account, with which you can normally do temporary installs with an additional prefix. This is what we use to hack around that the fact, that all those build systems try to write into existing nix derivations in the store, which they are of course not allowed to.

To me, this looks like the upstream build system needs changes - or we need to know about different options that it has, that we're not using, yet. TLDR: We need to be able to install into a different directory than we consume the existing dependency extensions from.
