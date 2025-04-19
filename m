From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sat, 19 Apr 2025 20:07:40 +0000
Message-ID: <394621.rc2051571230@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2051569911@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2051569911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2051571230
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    NEXT_TELEMETRY_DISABLED = 1;
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp -r .next $out/.next

I would prefer not overriding the builtin `installPhase` which I think should do some of this copying for you. I copy the `.next` directory manually and then remove some junk. But not 100% sure of the best way to package node apps.

```nix
{
postBuild = ''
      rm -r .next/cache
    '';

postInstall = ''
      cp -r .next $out/lib/node_modules/spliit2/
      rm -r $out/lib/node_modules/spliit2/{scripts,src}
    '';
}
```
