From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: add aarch64-darwin support
Date: Thu, 30 May 2024 13:59:50 +0000
Message-ID: <315899.rc1620782729@nixpkgs.nixlore.dev>
In-Reply-To: <315899.patch.0591be3bcf46@nixpkgs.nixlore.dev>
References: <315899@nixpkgs.nixlore.dev> <315899.patch.0591be3bcf46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315899#discussion_r1620782729
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -32,8 +43,17 @@ buildPythonPackage rec {
>      popd
>    '';
>  
> +  NIX_LDFLAGS = toString (lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  env.NIX_LDFLAGS = toString (lib.optionals stdenv.hostPlatform.isDarwin [
```
