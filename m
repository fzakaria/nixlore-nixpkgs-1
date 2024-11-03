From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mvnd: init at 1.0.2
Date: Sun, 03 Nov 2024 19:11:13 +0000
Message-ID: <337151.rc1827047385@nixpkgs.nixlore.dev>
In-Reply-To: <337151.patch.d64c6bdc876c@nixpkgs.nixlore.dev>
References: <337151@nixpkgs.nixlore.dev> <337151.patch.d64c6bdc876c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337151#discussion_r1827047385
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvnd/package.nix b/pkgs/by-name/mv/mvnd/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  mvnHash = "sha256-Bx0XSnpHNxNX07uVPc18py9qbnG5b3b7J4vs44ty034=";
> +
> +  nativeBuildInputs = [
> +    graalvmCEPackages.graalvm-ce
> +    installShellFiles
> +    makeWrapper
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Foundation ];

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Foundation ];
```
