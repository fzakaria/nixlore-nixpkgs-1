From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termcap: init at 1.3.1
Date: Tue, 09 Jan 2024 21:59:53 +0000
Message-ID: <279491.rc1446662134@nixpkgs.nixlore.dev>
In-Reply-To: <279491.patch.77b22b043cc7@nixpkgs.nixlore.dev>
References: <279491@nixpkgs.nixlore.dev> <279491.patch.77b22b043cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279491#discussion_r1446662134
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termcap/package.nix b/pkgs/by-name/te/termcap/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  preFixup = lib.optionalString stdenv.hostPlatform.isMinGW ''
> +    ${stdenv.cc.targetPrefix}cc -shared \
> +      -Wl,--out-implib,libtermcap.dll.a \
> +      -o libtermcap-0.dll \
> +      termcap.o tparam.o version.o
> +    install -Dm644 libtermcap-0.dll $out/bin/libtermcap-0.dll
> +    install -Dm644 libtermcap.dll.a $out/lib/libtermcap.dll.a
> +    rm $out/lib/libtermcap.a

We have a script to gather and symlink `dll`s, so we don't need to put them in the `bin` dir as MSYS2 does.
```suggestion
    install -Dm644 libtermcap-0.dll $out/lib/libtermcap-0.dll
    install -Dm644 libtermcap.dll.a $out/lib/libtermcap.dll.a
    rm $out/lib/libtermcap.a
```
