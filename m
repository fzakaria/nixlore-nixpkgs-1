From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: add aarch64-darwin support
Date: Thu, 06 Jun 2024 17:56:55 +0000
Message-ID: <315899.rc1629990377@nixpkgs.nixlore.dev>
In-Reply-To: <315899.patch.0591be3bcf46@nixpkgs.nixlore.dev>
References: <315899@nixpkgs.nixlore.dev> <315899.patch.0591be3bcf46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315899#discussion_r1629990377
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -32,8 +43,16 @@ buildPythonPackage rec {
>      popd
>    '';
>  
> +  env.NIX_LDFLAGS = toString (lib.optionals stdenv.hostPlatform.isDarwin [
> +    "-framework AppKit"
> +  ]);

```suggestion
  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework AppKit";
```
