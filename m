From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbdev: init at 2024-12-13
Date: Sat, 09 Nov 2024 18:05:19 +0000
Message-ID: <334750.rc1835480953@nixpkgs.nixlore.dev>
In-Reply-To: <334750.patch.cf54be2753cd@nixpkgs.nixlore.dev>
References: <334750@nixpkgs.nixlore.dev> <334750.patch.cf54be2753cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334750#discussion_r1835480953
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbdev/package.nix b/pkgs/by-name/db/dbdev/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
> +
> +  strictDeps = true;
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

gitUpdater does not update cargoHash
```suggestion
  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
