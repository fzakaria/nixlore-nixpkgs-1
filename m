From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: init at 0.8.5
Date: Sun, 07 Apr 2024 12:12:29 +0000
Message-ID: <302285.rc1554955472@nixpkgs.nixlore.dev>
In-Reply-To: <302285.patch.cc73232c885f@nixpkgs.nixlore.dev>
References: <302285@nixpkgs.nixlore.dev> <302285.patch.cc73232c885f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302285#discussion_r1554955472
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  } else throw "Unsupported platform";
> +
> +  unpackPhase = "tar -xzf $src";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp kcl $out/bin/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin
    cp kcl $out/bin/
    
    runHook postInstall
  '';
```
