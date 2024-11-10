From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objdiff: init at 2.0.0
Date: Sun, 10 Nov 2024 17:43:36 +0000
Message-ID: <335478.rc1835748238@nixpkgs.nixlore.dev>
In-Reply-To: <335478.patch.2341ddd64038@nixpkgs.nixlore.dev>
References: <335478@nixpkgs.nixlore.dev> <335478.patch.2341ddd64038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335478#discussion_r1835748238
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objdiff/package.nix b/pkgs/by-name/ob/objdiff/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = lib.optionals (!stdenv.isDarwin) [
> +    pkg-config
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = if stdenv.isDarwin then [ darwin.apple_sdk.frameworks.AppKit ] else [ fontconfig ];

```suggestion
  buildInputs = if stdenv.hostPlatform.isDarwin then [ darwin.apple_sdk.frameworks.AppKit ] else [ fontconfig ];
```
Same for other checks in the file.
