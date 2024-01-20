From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 00:57:23 +0000
Message-ID: <282133.rc1460102421@nixpkgs.nixlore.dev>
In-Reply-To: <282133.r1834137761@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.r1834137761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460102421
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/fastcap/default.nix b/pkgs/applications/science/physics/fastcap/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    rm $out/bin/README
> +    mkdir -p $out/share/doc/${pname}-${version}
> +    for f in doc/*.pdf ; do
> +      cp $f $out/share/doc/${pname}-${version}
> +    done
> +    mkdir -p $out/share/${pname}-${version}/examples
> +    cp -r examples/* $out/share/${pname}-${version}/examples
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/
    mv bin $out/bin
    rm $out/bin/README
    
    mkdir -p $out/share/doc/fastcap
    cp doc/*.pdf $out/share/doc/fastcap
    
    mkdir -p $out/share/fastcap
    mv examples $out/share/fastcap
    
    runHook postInstall
  '';
```
