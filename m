From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Wed, 08 May 2024 15:46:01 +0000
Message-ID: <310138.rc1594255856@nixpkgs.nixlore.dev>
In-Reply-To: <310138.patch.450780cb341a@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.patch.450780cb341a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1594255856
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    runHook preInstall
> +
> +    install -d $out/bin
> +    cp -Tr usr/bin $out/bin
> +
> +    install -d $out/lib
> +    cp -Tr lib $out/lib
> +    cp -r usr/lib/ultraleap-hand-tracking-service $out/lib

The AUR PKGBUILD file made the following symlinks:

`librealuvc.so.0.1.1` -> `librealuvc.so.0`
`librealuvc.so.0` -> `librealuvc.so`
`libLeapC.so.5` -> `libLeapC.so`

I'm not sure how well nix handles symlinks, so I'd recommend doing the following:

```suggestion
    cp -r usr/lib/ultraleap-hand-tracking-service $out/lib
    cp $out/lib/librealuvc.so.0.1.1 $out/lib/librealuvc.so.0
    cp $out/lib/librealuvc.so.0 $out/lib/librealuvc.so
    cp $out/lib/libLeapC.so.5 $out/lib/libLeapC.so
```

(Regardless, the dpkg does not contain `librealuvc.so.0`, `librealuvc.so`, or `libLeapC.so`)
