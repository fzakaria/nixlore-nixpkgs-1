From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Wed, 12 Jun 2024 13:38:28 +0000
Message-ID: <316248.rc1636483491@nixpkgs.nixlore.dev>
In-Reply-To: <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1636483491
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "open_webui" ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/open-webui \
> +      --set FRONTEND_BUILD_DIR "${frontend}/share/open-webui"
> +  '';

Please use `makeWrapperArgs` instead.
Otherwise, a double-wrapped package would be created.

```sh
$ nix-build -A open-webui
$ ls -a ./result/bin
>>> .  ..  ..open-webui-wrapped-wrapped  .open-webui-wrapped  open-webui
```
