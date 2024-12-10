From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Tue, 10 Dec 2024 14:56:38 +0000
Message-ID: <345554.rc1878255700@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1878255700
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unblob-native/default.nix b/pkgs/development/python-modules/unblob-native/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    maturinBuildHook
> +    cargoSetupHook
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];

```suggestion
  buildInputs = lib.optionals stdenvNoCC.isDarwin [ libiconv ];
```
