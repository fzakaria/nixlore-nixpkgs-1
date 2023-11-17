From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] when: init at 1.1.45
Date: Fri, 17 Nov 2023 16:56:32 +0000
Message-ID: <268055.rc1397612926@nixpkgs.nixlore.dev>
In-Reply-To: <268055.r1737476531@nixpkgs.nixlore.dev>
References: <268055@nixpkgs.nixlore.dev> <268055.r1737476531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268055#discussion_r1397612926
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/when/default.nix b/pkgs/applications/misc/when/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [ perl ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/man/man1
> +    install -m 755 when $out/bin/
> +    pod2man $out/bin/when $out/share/man/man1/when.1
> +  '';

Missing `preInstall`/`postInstall`.

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/man/man1
    install -m 755 when $out/bin/
    pod2man $out/bin/when $out/share/man/man1/when.1

    runHook postInstall
  '';
```
