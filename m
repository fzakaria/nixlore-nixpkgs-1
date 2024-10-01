From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Tue, 01 Oct 2024 14:56:47 +0000
Message-ID: <339059.rc1783019601@nixpkgs.nixlore.dev>
In-Reply-To: <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1783019601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +      mkdir -p $D
> +      magick $FAV -resize ''${size}x''${size} $D/ente-auth.png
> +    done
> +
> +    install -Dm444 linux/packaging/ente_auth.appdata.xml -t $out/share/metainfo
> +
> +    wrapProgram $out/bin/ente_auth \
> +      --prefix PATH : ${lib.makeBinPath runtimeInputs}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
```
