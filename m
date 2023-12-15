From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-in-blackbox: init at 0.1.1
Date: Fri, 15 Dec 2023 12:16:17 +0000
Message-ID: <268752.rc1427912027@nixpkgs.nixlore.dev>
In-Reply-To: <268752.patch.54ad786ee2d3@nixpkgs.nixlore.dev>
References: <268752@nixpkgs.nixlore.dev> <268752.patch.54ad786ee2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268752#discussion_r1427912027
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix b/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [
> +    gnome.nautilus-python
> +    python3.pkgs.pygobject3
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/nautilus-python/extensions
> +    cp ./nautilus-open-in-blackbox.py $out/share/nautilus-python/extensions

```suggestion
    install -Dm555 nautilus-open-in-blackbox.py -t $out/share/nautilus-python/extensions
    
    runHook postInstall
```
and delete the `mkdir` line
