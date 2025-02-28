From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tray-tui: init at 0.1.0
Date: Fri, 28 Feb 2025 15:28:21 +0000
Message-ID: <385338.rc1975603369@nixpkgs.nixlore.dev>
In-Reply-To: <385338.patch.979c08d17193@nixpkgs.nixlore.dev>
References: <385338@nixpkgs.nixlore.dev> <385338.patch.979c08d17193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385338#discussion_r1975603369
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tray-tui/package.nix b/pkgs/by-name/tr/tray-tui/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    CMD=tray-tui
> +    installShellCompletion --cmd $CMD\
> +      --bash <($out/bin/$CMD --completions bash) \
> +      --zsh <($out/bin/$CMD --completions zsh) \
> +      --fish <($out/bin/$CMD --completions fish)

```suggestion
    installShellCompletion --cmd tray-tui \
      --bash <($out/bin/tray-tui --completions bash) \
      --zsh <($out/bin/tray-tui --completions zsh) \
      --fish <($out/bin/tray-tui --completions fish)
```
Nit: Convention is to not use variables here
