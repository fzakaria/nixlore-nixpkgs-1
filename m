From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Mon, 10 Feb 2025 08:54:06 +0000
Message-ID: <380725.rc1948624988@nixpkgs.nixlore.dev>
In-Reply-To: <380725.patch.d6f2566ca967@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev> <380725.patch.d6f2566ca967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#discussion_r1948624988
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/safestringlib/package.nix b/pkgs/by-name/sa/safestringlib/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp ../libsafestring_shared.so $out/lib/libsafestring.so
> +    cp ../libsafestring_static.a $out/lib/libsafestring.a
> +    mkdir -p $out/
> +    cp -r ../../include  $out/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
  
    mkdir -p $out/lib
    cp ../libsafestring_shared.so $out/lib/libsafestring.so
    cp ../libsafestring_static.a $out/lib/libsafestring.a
    mkdir -p $out/
    cp -r ../../include  $out/

    runHook postInstall
  '';
```
