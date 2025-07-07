From: "shellhazard" <shellhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbtpl: init at 1.1.0
Date: Mon, 07 Jul 2025 06:49:03 +0000
Message-ID: <422607.rc2189121420@nixpkgs.nixlore.dev>
In-Reply-To: <422607.rc2189009883@nixpkgs.nixlore.dev>
References: <422607@nixpkgs.nixlore.dev> <422607.rc2189009883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422607#discussion_r2189121420
X-GitHub-Login: shellhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbtpl/package.nix b/pkgs/by-name/db/dbtpl/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  vendorHash = "sha256-5ISkkGnuhmmFVGiHrgPD4LepFNjHUab28Siuqt6ZKdA=";
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  preBuild = ''

I ran into issues here; after applying your other feedback, both `preBuild` and `postBuild` started failing:
```
substitute(): ERROR: file 'vendor/github.com/xo/ox/ox.go' does not exist
```
However, I switched to using [`modPostBuild`
](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#modpostbuild-var-go-modpostbuild) which seems to be the recommended approach for `buildGoModule` and it worked (but required a change to the vendor hash).
