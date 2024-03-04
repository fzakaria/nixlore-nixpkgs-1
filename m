From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Mon, 04 Mar 2024 21:16:16 +0000
Message-ID: <290808.rc1511807613@nixpkgs.nixlore.dev>
In-Reply-To: <290808.patch.5cb48378d622@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev> <290808.patch.5cb48378d622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#discussion_r1511807613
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

@pcasaretto I think we should rather stick to `dontConfigure = true;` due to the issue you [mentioned](https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1977033010). If you need to provide the xcode path, you could use the approach that I have already used [here](https://github.com/rollf/nixpkgs/blob/ad70200fc52e220150f7ec6739537bf6cfa832b0/pkgs/development/compilers/corretto/11.nix#L33) (i.e. simply adapt the gradle file to add the necessary options)
