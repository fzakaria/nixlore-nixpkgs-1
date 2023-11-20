From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] when: init at 1.1.45
Date: Mon, 20 Nov 2023 19:08:14 +0000
Message-ID: <268055.rc1399627908@nixpkgs.nixlore.dev>
In-Reply-To: <268055@nixpkgs.nixlore.dev>
References: <268055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268055#discussion_r1399627908
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/when/default.nix b/pkgs/applications/misc/when/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -m 755 when $out/bin/

This can be done in one line
```suggestion
    install -Dm755 when $out/bin/when
```
or you can also do
```suggestion
    install -Dm755 when -t $out/bin
```
whichever seems better to you
