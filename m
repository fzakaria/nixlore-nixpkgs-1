From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Mon, 01 Sep 2025 14:54:21 +0000
Message-ID: <416560.rc2314168951@nixpkgs.nixlore.dev>
In-Reply-To: <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2314168951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  # 1 - turn language locale gen back on
> +  # 2 - set the app version (upstream does this in a github runner)
> +  # 3 - run build_runner to make model .part files and language locale gen
> +  preBuild = ''
> +    substituteInPlace pubspec.yaml --replace-fail "generate: false" "generate: true"
> +    substituteInPlace pubspec.yaml --replace-fail "version: 0.0.0" "version: ${version}"

```suggestion
    substituteInPlace pubspec.yaml \
      --replace-fail "generate: false" "generate: true" \
      --replace-fail "version: 0.0.0" "version: ${version}"
```
