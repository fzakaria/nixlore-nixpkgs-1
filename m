From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flclash: 0.8.66 -> 0.8.68
Date: Tue, 12 Nov 2024 17:31:29 +0000
Message-ID: <354587.rc1838511682@nixpkgs.nixlore.dev>
In-Reply-To: <354587.patch.40b196272f18@nixpkgs.nixlore.dev>
References: <354587@nixpkgs.nixlore.dev> <354587.patch.40b196272f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354587#discussion_r1838511682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
> @@ -60,7 +70,9 @@ flutter.buildFlutterApplication {
>  
>    patchPhase = ''
>      runHook prePatch
> +
>      substituteInPlace lib/clash/core.dart --replace-fail 'DynamicLibrary.open("libclash.so")' 'DynamicLibrary.open("${libclash}/lib/libclash.so")'
> +
>      runHook postPatch
>    '';

```suggestion
  postPatch = ''
    substituteInPlace lib/clash/core.dart \
      --replace-fail 'DynamicLibrary.open("libclash.so")' 'DynamicLibrary.open("${libclash}/lib/libclash.so")'
  '';
```
this breaks patches
