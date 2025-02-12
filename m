From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Wed, 12 Feb 2025 08:08:36 +0000
Message-ID: <348202.rc1952164151@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.6e786e0df365@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.6e786e0df365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r1952164151
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/package.nix b/pkgs/by-name/az/azure-sdk-for-cpp/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    storage-queues
> +    tables
> +  ];
> +
> +  buildPhase = null;
> +  installPhase = ''
> +    mkdir $out
> +  '';

```suggestion
  dontBuild = true;
  installPhase = ''
    runHook preInstall
    mkdir $out
    runHook postInstall
  '';
```
