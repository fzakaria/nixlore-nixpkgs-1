From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakectl: init at 1.53.0
Date: Thu, 27 Mar 2025 17:51:11 +0000
Message-ID: <393744.rc2017304190@nixpkgs.nixlore.dev>
In-Reply-To: <393744.patch.3ac09bba3d7d@nixpkgs.nixlore.dev>
References: <393744@nixpkgs.nixlore.dev> <393744.patch.3ac09bba3d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393744#discussion_r2017304190
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lakectl/package.nix b/pkgs/by-name/la/lakectl/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    if [[ "$versionOutput" == *"lakectl version: ${finalAttrs.version}"* ]]; then
> +      echo "Version check passed!"
> +    else
> +      echo "Version check failed!"
> +      echo "Expected version: 'lakectl version: ${finalAttrs.version}'"
> +      echo "Got version: $versionOutput"
> +      exit 1
> +    fi

```suggestion
    fi
    
    runHook postInstallCheck
```
