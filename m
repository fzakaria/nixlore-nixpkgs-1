From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Mon, 04 Mar 2024 21:43:46 +0000
Message-ID: <289664.rc1511836874@nixpkgs.nixlore.dev>
In-Reply-To: <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1511836874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +    # Patch library paths in dependencies.
> +    substituteInPlace "$cargoDepsCopy"/libappindicator-sys-*/src/lib.rs \
> +      --replace-fail 'libayatana-appindicator3.so.1' '${libayatana-appindicator}/lib/libayatana-appindicator3.so.1'
> +  '';
> +
> +  postInstall = ''
> +    mv "$out"/bin/{gitbutler-app,'${meta.mainProgram}'}

```suggestion
    mv "$out"/bin/{gitbutler-app,'git-butler'}
```
a change to meta should not trigger a rebuild
