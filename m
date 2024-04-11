From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Thu, 11 Apr 2024 10:14:18 +0000
Message-ID: <293032.rc1560780554@nixpkgs.nixlore.dev>
In-Reply-To: <293032.patch.453aff31c66e@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev> <293032.patch.453aff31c66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#discussion_r1560780554
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
> @@ -1,37 +1,94 @@
> [...]
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/bin
> +      install -Dm755 usr/local/bin/dockutil -t $out/bin
> +      runHook postInstall
> +    '';
> +  });

```suggestion

    meta = meta // {
      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    };
  });
```
