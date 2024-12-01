From: "pouya-abbassi" <pouya-abbassi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump and rename siduck76-st > st-snazzy
Date: Sun, 01 Dec 2024 20:01:24 +0000
Message-ID: <360236.rc1864999335@nixpkgs.nixlore.dev>
In-Reply-To: <360236.patch.dbe6cd859a9e@nixpkgs.nixlore.dev>
References: <360236@nixpkgs.nixlore.dev> <360236.patch.dbe6cd859a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360236#discussion_r1864999335
X-GitHub-Login: pouya-abbassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/st-snazzy/package.nix b/pkgs/by-name/st/st-snazzy/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    TERMINFO=$out/share/terminfo make install PREFIX=$out
> +
> +    runHook postInstall
> +  '';

It doesn't compile when I apply this change. I get the following error:
```
       > mkdir -p /usr/local/bin
       > mkdir: cannot create directory '/usr': Permission denied
       > make: *** [Makefile:46: install] Error 1
```
I'm relatively new to Nix, so I don't quite understand why you made that suggestion and what the difference is between the two forms.
I have also tried this and got the same result:
```
  env.TERMINFO = "${placeholder "out"}/share/terminfo make install PREFIX=${placeholder "out"}";
```
