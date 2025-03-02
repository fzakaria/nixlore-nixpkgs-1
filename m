From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1
Date: Sun, 02 Mar 2025 15:02:11 +0000
Message-ID: <365723.rc1976648291@nixpkgs.nixlore.dev>
In-Reply-To: <365723.patch.614ae046958a@nixpkgs.nixlore.dev>
References: <365723@nixpkgs.nixlore.dev> <365723.patch.614ae046958a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365723#discussion_r1976648291
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/mtk --prefix PATH : ${lib.makeBinPath [ finalAttrs.python ]}
> +    wrapProgram $out/bin/mtk_gui --prefix PATH : ${lib.makeBinPath [ finalAttrs.python ]}
> +  '';

```suggestion
```
Will be done automatically if you have python in buildInputs
