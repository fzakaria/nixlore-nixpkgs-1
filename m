From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfid: init at 0.2.8
Date: Sun, 18 Feb 2024 19:08:10 +0000
Message-ID: <289589.rc1493826739@nixpkgs.nixlore.dev>
In-Reply-To: <289589.patch.8ac914904ebe@nixpkgs.nixlore.dev>
References: <289589@nixpkgs.nixlore.dev> <289589.patch.8ac914904ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289589#discussion_r1493826739
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfid/package.nix b/pkgs/by-name/pd/pdfid/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share/pdfid}
> +    cp -a * $out/share/pdfid/
> +    makeWrapper ${python3}/bin/python $out/bin/pdfid \

```suggestion
    makeWrapper ${lib.getExe python3} $out/bin/${meta.mainProgram} \
```
