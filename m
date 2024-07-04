From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ooklaserver: init at 2.11.1.2
Date: Thu, 04 Jul 2024 00:37:47 +0000
Message-ID: <324410.rc1664941045@nixpkgs.nixlore.dev>
In-Reply-To: <324410.patch.155b675882ae@nixpkgs.nixlore.dev>
References: <324410@nixpkgs.nixlore.dev> <324410.patch.155b675882ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324410#discussion_r1664941045
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/ooklaserver/package.nix b/pkgs/by-name/oo/ooklaserver/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip autoPatchelfHook ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    unzip ${filenameMapping.${stdenv.system}}
> +    install -Dm555 OoklaServer${stdenv.hostPlatform.extensions.executable} "$out/bin/OoklaServer"
> +    install -Dm555 OoklaServer.properties.default "$out/etc/OoklaServer.properties.default"

```suggestion
    install -Dm444 OoklaServer.properties.default "$out/etc/OoklaServer.properties.default"
```

Oops missed the x bit.
