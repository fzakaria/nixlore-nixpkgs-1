From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpat: init at 1.3.0
Date: Sun, 10 Aug 2025 01:24:30 +0000
Message-ID: <384907.rc2265073354@nixpkgs.nixlore.dev>
In-Reply-To: <384907.patch.ba8ec9a36d0f@nixpkgs.nixlore.dev>
References: <384907@nixpkgs.nixlore.dev> <384907.patch.ba8ec9a36d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384907#discussion_r2265073354
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpat/package.nix b/pkgs/by-name/mc/mcpat/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildPhase = ''
> +    make -f makefile
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp mcpat $out/bin/
> +  '';

We can do

```suggestion
  installPhase = ''
    runHook preInstall
  
    install -Dm755 -T mcpat "$out/bin/mcpat"
  
    runHook postInstall
  '';
```
