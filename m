From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exe2hex: init at 1.5.2-unstable-2020-04-27
Date: Sat, 24 Feb 2024 11:30:19 +0000
Message-ID: <288126.rc1501410761@nixpkgs.nixlore.dev>
In-Reply-To: <288126.rc1501405819@nixpkgs.nixlore.dev>
References: <288126@nixpkgs.nixlore.dev> <288126.rc1501405819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288126#discussion_r1501410761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exe2hex/package.nix b/pkgs/by-name/ex/exe2hex/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share/exe2hex}
> +    cp exe2hex.py $out/share/exe2hex/
> +    makeWrapper ${python3}/bin/python $out/bin/exe2hex \
> +      --add-flags "$out/share/exe2hex/exe2hex.py" \
> +      --prefix PYTHONPATH : ${python3Packages.makePythonPath propagatedBuildInputs}

can remove installPhase and just do.
```nix
  postInstall = ''
    install -Dm 555 exe2hex.py $out/bin/exe2hex
  '';
```

and there are some hardcoded paths in the script which aren't going to work ~and the script is almost 10 years old....~ [edit] 4 years old.
