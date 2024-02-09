From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Fri, 09 Feb 2024 14:07:58 +0000
Message-ID: <286284.rc1484368019@nixpkgs.nixlore.dev>
In-Reply-To: <286284.patch.fb5603461839@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.patch.fb5603461839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1484368019
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +        };
> +    };
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  installPhase = ''
> +    install -D xcbeautify $out/bin/xcbeautify
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    install -D xcbeautify $out/bin/xcbeautify
    
    runHook postInstall
  '';
```
