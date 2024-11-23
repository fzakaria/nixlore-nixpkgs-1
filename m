From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hydrogram: init at 0.1.4
Date: Sat, 23 Nov 2024 11:50:37 +0000
Message-ID: <299966.rc1855179685@nixpkgs.nixlore.dev>
In-Reply-To: <299966.patch.5bd3eeba769d@nixpkgs.nixlore.dev>
References: <299966@nixpkgs.nixlore.dev> <299966.patch.5bd3eeba769d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299966#discussion_r1855179685
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydrogram/default.nix b/pkgs/development/python-modules/hydrogram/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pythonImportsCheck = [
> +    "hydrogram"
> +    "hydrogram.errors"
> +    "hydrogram.types"
> +  ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +

```suggestion
```
`buildPythonPackage` sets `passthru.updateScript` by default.
https://github.com/NixOS/nixpkgs/blob/fc26d5c5649c9b4499c651485491c019df12765a/pkgs/development/interpreters/python/mk-python-derivation.nix#L310-L315
