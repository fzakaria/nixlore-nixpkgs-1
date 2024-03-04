From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Mon, 04 Mar 2024 21:20:42 +0000
Message-ID: <290808.rc1511814126@nixpkgs.nixlore.dev>
In-Reply-To: <290808.rc1511807613@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev> <290808.rc1511807613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#discussion_r1511814126
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -21,14 +27,34 @@ let
> [...]
> +      ++
> +      metalFrameworks
> +    );
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    bash configure --with-xcode-path=$(xcode-select -p)

Maybe (guessing here):

```bash
substituteInPlace $file --replace "command += project.correttoCommonFlags" "command += project.correttoCommonFlags + ['--with-xcode-path=$(xcode-select -p)']"
```
