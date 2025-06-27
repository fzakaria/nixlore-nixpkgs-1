From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: move from binaries to js execution
Date: Fri, 27 Jun 2025 10:46:33 +0000
Message-ID: <419881.rc2171605925@nixpkgs.nixlore.dev>
In-Reply-To: <419881.patch.f28c18709b88@nixpkgs.nixlore.dev>
References: <419881@nixpkgs.nixlore.dev> <419881.patch.f28c18709b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419881#discussion_r2171605925
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -1,71 +1,46 @@
> [...]
> +  ];
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    install "${os}-${arch}/${executableName}" -Dm755 -t "$out"/bin
> +    mkdir -p $out/lib/${finalAttrs.pname}
> +    cp -r ./* $out/lib/${finalAttrs.pname}/

```suggestion
    mkdir -p $out/share/${finalAttrs.pname}
    cp -r ./* $out/share/${finalAttrs.pname}/
```
