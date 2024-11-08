From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno-cli: init at 1.34.2, bruno: 1.34 -> 1.34.2
Date: Fri, 08 Nov 2024 05:38:46 +0000
Message-ID: <354339.rc1833729689@nixpkgs.nixlore.dev>
In-Reply-To: <354339.patch.3649bd752c8d@nixpkgs.nixlore.dev>
References: <354339@nixpkgs.nixlore.dev> <354339.patch.3649bd752c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354339#discussion_r1833729689
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/bru \
> +      --prefix NODE_PATH : $out/lib/node_modules/usebruno/node_modules/electron-notarize/node_modules \
> +      --prefix NODE_PATH : $out/lib/node_modules
> +  '';
> +
> +  buildInputs = bruno.buildInputs ++ [ ];

This pulls in unnecessary dependencies (I'm not sure whether we need apple-sdk as I can't test that)

```suggestion
  buildInputs =
    [
      pango
    ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      # fix for: https://github.com/NixOS/nixpkgs/issues/272156
      apple-sdk_11
    ];
```
