From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher-{client,ui-qt}: init at 1.1.2
Date: Sun, 15 Dec 2024 08:19:33 +0000
Message-ID: <365142.rc1885549116@nixpkgs.nixlore.dev>
In-Reply-To: <365142.patch.ab633cfc15c9@nixpkgs.nixlore.dev>
References: <365142@nixpkgs.nixlore.dev> <365142.patch.ab633cfc15c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365142#discussion_r1885549116
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix b/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  # the program refuses to start when QT_STYLE_OVERRIDE is set
> +  # https://github.com/minecraft-linux/mcpelauncher-ui-qt/issues/25
> +  preFixup = ''
> +    qtWrapperArgs+=(
> +      --prefix PATH : ${lib.makeBinPath [ mcpelauncher-client ]}
> +      --set QT_STYLE_OVERRIDE ""

```suggestion
      --unset QT_STYLE_OVERRIDE
```
