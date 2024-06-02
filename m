From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-js-debug: init at 1.90.0
Date: Sun, 02 Jun 2024 17:42:30 +0000
Message-ID: <305824.rc1623615589@nixpkgs.nixlore.dev>
In-Reply-To: <305824.patch.2bd7c2787428@nixpkgs.nixlore.dev>
References: <305824@nixpkgs.nixlore.dev> <305824.patch.2bd7c2787428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305824#discussion_r1623615589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-js-debug/package.nix b/pkgs/by-name/vs/vscode-js-debug/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  npmDepsHash = "sha256-M4h2p8GLVjBDla0ile1jKWF6wPSdgcumx2GKm9KGmlw=";
> +
> +  nativeBuildInputs = [ pkg-config nodePackages.node-gyp ];
> +
> +  buildInputs = [ libsecret ];
> +
> +  postPatch = ''
> +    ${jq}/bin/jq '

```suggestion
    jq '
```
cross only works if it is in nativeBuildInputs
