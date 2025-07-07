From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Mon, 07 Jul 2025 16:45:12 +0000
Message-ID: <423177.rc2190616629@nixpkgs.nixlore.dev>
In-Reply-To: <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2190616629
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    mkdir --parents $out/bin/
> +    cp gogh.sh $out/bin/${finalAttrs.meta.mainProgram}
> +    cp *.py $out/bin/
> +    cp apply-colors.sh $out/bin/
> +    cp -r installs themes $out/bin/
> +    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
> +      --prefix PYTHONPATH : "${finalAttrs.pythonEnv}/lib/python${finalAttrs.pythonEnv.pythonVersion}/site-packages" \

```suggestion
      --prefix PYTHONPATH : "${finalAttrs.pythonEnv}/${finalAttrs.pythonEnv.sitePackages}" \
```
