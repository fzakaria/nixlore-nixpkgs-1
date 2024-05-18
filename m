From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: fix build
Date: Sat, 18 May 2024 08:08:56 +0000
Message-ID: <312610.rc1605699230@nixpkgs.nixlore.dev>
In-Reply-To: <312610.rc1605699087@nixpkgs.nixlore.dev>
References: <312610@nixpkgs.nixlore.dev> <312610.rc1605699087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312610#discussion_r1605699230
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/package.nix b/pkgs/by-name/pl/platformsh/package.nix
> @@ -39,7 +42,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> -    install -Dm755 platformsh $out/bin/platformsh
> +    install -Dm755 platform $out/bin/platform
> +
> +    installShellCompletion completion/bash/platform.bash \

```
[nix-shell:~/Developer/nixpkgs/result]$ tree
.
├── bin
│   └── platform
└── share
    ├── bash-completion
    │   └── completions
    │       └── platform.bash
    └── zsh
        └── site-functions
            └── _platform
```

the result looked fine for me
