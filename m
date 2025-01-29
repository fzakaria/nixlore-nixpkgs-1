From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctags-lsp: init at 0.6.1
Date: Wed, 29 Jan 2025 16:29:12 +0000
Message-ID: <377695.rc1934211468@nixpkgs.nixlore.dev>
In-Reply-To: <377695.patch.e958b1f7cd40@nixpkgs.nixlore.dev>
References: <377695@nixpkgs.nixlore.dev> <377695.patch.e958b1f7cd40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377695#discussion_r1934211468
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctags-lsp/package.nix b/pkgs/by-name/ct/ctags-lsp/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/ctags-lsp \
> +      --prefix PATH : ${lib.makeBinPath [ universal-ctags ]}

To make it easier to override by the user's own `ctags`, I'd suggest:

```suggestion
      --suffix PATH : ${lib.makeBinPath [ universal-ctags ]}
```
