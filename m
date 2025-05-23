From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Fri, 23 May 2025 19:08:07 +0000
Message-ID: <410234.rc2105262850@nixpkgs.nixlore.dev>
In-Reply-To: <410234.patch.91aa338ee763@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev> <410234.patch.91aa338ee763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#discussion_r2105262850
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g-/g-golf/package.nix b/pkgs/by-name/g-/g-golf/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    sed -i "s|SITEDIR=.*$|SITEDIR="$out/${guile.siteDir}"|" configure.ac
> +    sed -i "s|SITECCACHEDIR=.*$|SITECCACHEDIR="$out/${guile.siteCcacheDir}"|" configure.ac
> +  '';
> +
> +  checkPhase = ''
> +    xvfb-run make check
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    xvfb-run make check
    runHook postCheck
  '';
```
Do not omit calling hooks, so that others could easily override your package
