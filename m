From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colstr: init at 1.0.0
Date: Mon, 25 Dec 2023 20:53:06 +0000
Message-ID: <276491.rc1436152228@nixpkgs.nixlore.dev>
In-Reply-To: <276491.patch.3522351939a8@nixpkgs.nixlore.dev>
References: <276491@nixpkgs.nixlore.dev> <276491.patch.3522351939a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276491#discussion_r1436152228
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colstr/package.nix b/pkgs/by-name/co/colstr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [ gcc ];
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    g++ main.cpp
> +    mkdir -p $out/bin
> +    mv a.out $out/bin/colstr

```suggestion
    install -Dm755 a.out $out/bin/colstr
```
