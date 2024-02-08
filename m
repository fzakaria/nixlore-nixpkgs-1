From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heynote: init at 1.6.0
Date: Thu, 08 Feb 2024 01:36:37 +0000
Message-ID: <287071.rc1482311408@nixpkgs.nixlore.dev>
In-Reply-To: <287071.patch.7929252ae15f@nixpkgs.nixlore.dev>
References: <287071@nixpkgs.nixlore.dev> <287071.patch.7929252ae15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287071#discussion_r1482311408
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heynote/package.nix b/pkgs/by-name/he/heynote/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    substituteInPlace $out/share/applications/heynote.desktop \
> +      --replace 'Exec=AppRun' 'Exec=heynote'
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${electron}/bin/electron $out/bin/heynote \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/heynote \
```
