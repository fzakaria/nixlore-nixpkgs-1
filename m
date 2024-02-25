From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-search: init at 0.3.1
Date: Sun, 25 Feb 2024 17:33:07 +0000
Message-ID: <291391.rc1501864401@nixpkgs.nixlore.dev>
In-Reply-To: <291391.patch.f7cf27ea847a@nixpkgs.nixlore.dev>
References: <291391@nixpkgs.nixlore.dev> <291391.patch.f7cf27ea847a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291391#discussion_r1501864401
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-search/package.nix b/pkgs/by-name/js/json-search/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    json_c
> +    pkg-config
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp json-search $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 json-search -t $out/bin
    runHook postInstall
  '';
```
