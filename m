From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 16:20:31 +0000
Message-ID: <296127.rc1528869516@nixpkgs.nixlore.dev>
In-Reply-To: <296127.patch.2d76120d0cbc@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.patch.2d76120d0cbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528869516
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mkdir -p $out
> +    cp -r usr/share/ $out/
> +    cp -r usr/lib/proton-mail/resources/app.asar $out/share/
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    makeWrapper ${lib.getExe electron} $out/bin/${binName} \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/${mainProgram} \
```
