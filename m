From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-desktop: make libXcursor hack optional
Date: Mon, 06 Nov 2023 18:46:11 +0000
Message-ID: <265894.rc1383807314@nixpkgs.nixlore.dev>
In-Reply-To: <265894.patch.185d51620bde@nixpkgs.nixlore.dev>
References: <265894@nixpkgs.nixlore.dev> <265894.patch.185d51620bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265894#discussion_r1383807314
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix
> @@ -0,0 +1,50 @@
> [...]
> +      "''${qtWrapperArgs[@]}"
> +      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
> +    )
> +    if ${lib.boolToString xcursorHack}; then
> +      # Hack to load libXcursor on some setups
> +      # https://github.com/NixOS/nixpkgs/issues/181176
> +      wrapperArgs+=(--prefix LD_LIBRARY_PATH : "${xorg.libXcursor}/lib")
> +    fi

```suggestion
      ${lib.optionalString xcursorHack ''    
        # Hack to load libXcursor on some setups
        # https://github.com/NixOS/nixpkgs/issues/181176
        --prefix LD_LIBRARY_PATH : "${xorg.libXcursor}/lib"
      ''}
    )
```
