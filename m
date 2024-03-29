From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gordonflashtool: init at 10
Date: Fri, 29 Mar 2024 21:30:31 +0000
Message-ID: <299295.rc1544887814@nixpkgs.nixlore.dev>
In-Reply-To: <299295.patch.62cc7fa3346e@nixpkgs.nixlore.dev>
References: <299295@nixpkgs.nixlore.dev> <299295.patch.62cc7fa3346e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299295#discussion_r1544887814
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gordonflashtool/package.nix b/pkgs/by-name/go/gordonflashtool/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    # build the gordon binary
> +    make all-boot-code
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp gordon $out/bin/gordon
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 gordon $out/bin/gordon
    runHook postInstall
  '';
```
