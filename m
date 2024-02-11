From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Sun, 11 Feb 2024 22:08:12 +0000
Message-ID: <286284.rc1485674154@nixpkgs.nixlore.dev>
In-Reply-To: <286284.patch.fb5603461839@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.patch.fb5603461839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1485674154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/cpisciotta/xcbeautify/releases/download/${version}/xcbeautify-${version}-${stdenv.hostPlatform.darwinArch}-apple-macosx.zip";
> +    sha256 = lib.getAttr stdenv.hostPlatform.darwinArch {
> +            arm64 = "sha256-4b4mXT5IfNOS8iOrZASDhTrmOehG4mePcoiKxR+IdZk=";
> +            x86_64 = "sha256-adEfAK7n3Q/Yd1deyJx7htX7hZaGDztEeBv4z2A0wzg=";
> +        };
> +    };

```suggestion
    hash = lib.getAttr stdenv.hostPlatform.darwinArch {
      arm64 = "sha256-4b4mXT5IfNOS8iOrZASDhTrmOehG4mePcoiKxR+IdZk=";
      x86_64 = "sha256-adEfAK7n3Q/Yd1deyJx7htX7hZaGDztEeBv4z2A0wzg=";
    };
  };
```
nix files always use 2 spaces to intend
