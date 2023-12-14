From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Thu, 14 Dec 2023 14:54:11 +0000
Message-ID: <273740.rc1426829348@nixpkgs.nixlore.dev>
In-Reply-To: <273740.rc1425317711@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.rc1425317711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1426829348
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +symlinkJoin {
> +
> +  inherit pname version name meta pos;
> +
> +  paths = [ tectonic ];
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +  passthru = { biber = biber; };

I meant:

```nix
passthru = {
  biber = biber-for-tectonic;
};
```
