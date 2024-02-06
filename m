From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetragon: init at 0.11.0
Date: Tue, 06 Feb 2024 07:12:39 +0000
Message-ID: <286147.rc1479310498@nixpkgs.nixlore.dev>
In-Reply-To: <286147.patch.507aa326d57a@nixpkgs.nixlore.dev>
References: <286147@nixpkgs.nixlore.dev> <286147.patch.507aa326d57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286147#discussion_r1479310498
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace bpf/Makefile --replace '/bin/bash' '${bash}/bin/bash'
> +    substituteInPlace pkg/defaults/defaults.go --replace '/var/lib/tetragon/' $out/lib/tetragon/bpf/
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib/tetragon

```suggestion
    mkdir -p $out/lib/tetragon $out/lib/tetragon/tetragon.tp.d/
```
