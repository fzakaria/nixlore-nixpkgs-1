From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Wed, 06 Dec 2023 00:43:11 +0000
Message-ID: <271496.rc1416478194@nixpkgs.nixlore.dev>
In-Reply-To: <271496.patch.f7feb162fcaa@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev> <271496.patch.f7feb162fcaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#discussion_r1416478194
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/StarlaneStudios/Surrealist/releases/download/v${version}/surrealist-v${version}-linux.deb";
> +    hash = "sha256-ZTm/Qkl96H1IBNvjvCS9XFqYNIK0+KzP6uwbIOwbHgk=";
> +  };
> +
> +  unpackPhase = ''
> +    ${dpkg}/bin/dpkg -x $src ./
> +  '';

```suggestion
  unpackPhase = ''
    runHook preUnpack
    ${dpkg}/bin/dpkg -x $src ./
    runHook postUnpack
  '';
```

Or even

```suggestion
  unpackCmd = ''
    ${dpkg}/bin/dpkg -x $src ./
  '';
```
