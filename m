From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: fix cross build
Date: Tue, 13 Aug 2024 10:38:11 +0000
Message-ID: <334339.rc1715071716@nixpkgs.nixlore.dev>
In-Reply-To: <334339.patch.b1d3ab18e56a@nixpkgs.nixlore.dev>
References: <334339@nixpkgs.nixlore.dev> <334339.patch.b1d3ab18e56a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334339#discussion_r1715071716
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
> @@ -62,7 +62,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cpu = platform:
> +      let name = platform.parsed.cpu.name;
> +      in ({ "x86_64" = "x64";
> +            "i686" = "x86";
> +            "arm" = "arm";
> +            "aarch64" = "arm64";
> +          }.${platform.parsed.cpu.name}
> +        or (throw "no entry for cpu: ${name}"));

We can inline stdenv.HostPlatform since it's the only actual parameter.
I'd also inline `platform.parsed.cpu.name`.

```suggestion
    cpu =
         ({ "x86_64" = "x64";
            "i686" = "x86";
            "arm" = "arm";
            "aarch64" = "arm64";
          }.${stdenv.hostPlatform.parsed.cpu.name}
        or (throw "no entry for cpu: ${stdenv.hostPlatform.parsed.cpu.name}"));
```

I think this way it's easier to read
