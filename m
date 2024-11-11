From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nlpo3: init at 1.3.0
Date: Mon, 11 Nov 2024 16:53:14 +0000
Message-ID: <318279.rc1836960465@nixpkgs.nixlore.dev>
In-Reply-To: <318279.patch.7a26f140f9ec@nixpkgs.nixlore.dev>
References: <318279@nixpkgs.nixlore.dev> <318279.patch.7a26f140f9ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318279#discussion_r1836960465
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    rustPlatform.cargoSetupHook
> +    rustc
> +    cargo
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
```
