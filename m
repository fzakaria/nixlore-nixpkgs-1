From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsocks: init at 1.0.4
Date: Mon, 25 Mar 2024 11:41:57 +0000
Message-ID: <296852.rc1537454794@nixpkgs.nixlore.dev>
In-Reply-To: <296852.patch.4d16584c4140@nixpkgs.nixlore.dev>
References: <296852@nixpkgs.nixlore.dev> <296852.patch.4d16584c4140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296852#discussion_r1537454794
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsocks/package.nix b/pkgs/by-name/mi/microsocks/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "microsocks";
> +    rev = "v${version}";
> +    hash = "sha256-cB2XMWjoZ1zLAmAfl/nqjdOyBDKZ+xtlEmqsZxjnFn0=";
> +  };
> +
> +  installPhase = ''
> +    install -Dm 755 microsocks -t $out/bin/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm 755 microsocks -t $out/bin/
    runHook postInstall
  '';
```
