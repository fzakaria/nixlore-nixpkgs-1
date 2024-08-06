From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] villain: init at 2.1.0
Date: Tue, 06 Aug 2024 05:19:54 +0000
Message-ID: <330857.rc1704922767@nixpkgs.nixlore.dev>
In-Reply-To: <330857.patch.3c282dcb850e@nixpkgs.nixlore.dev>
References: <330857@nixpkgs.nixlore.dev> <330857.patch.3c282dcb850e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330857#discussion_r1704922767
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/villain/package.nix b/pkgs/by-name/vi/villain/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share/villain}
> +    rm README.md requirements.txt LICENSE.md
> +    cp -a * $out/share/villain/
> +    makeWrapper ${python3}/bin/python $out/bin/villain \
> +      --add-flags "$out/share/villain/Villain.py" \
> +      --prefix PYTHONPATH : ${python3Packages.makePythonPath propagatedBuildInputs}

```suggestion
      --prefix PYTHONPATH : ${python3Packages.makePythonPath dependencies}
```
