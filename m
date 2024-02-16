From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] figurine: init at 1.3.0, maintainers: add ironicbadger
Date: Fri, 16 Feb 2024 02:12:24 +0000
Message-ID: <289152.rc1491881815@nixpkgs.nixlore.dev>
In-Reply-To: <289152.patch.e759a00acfc0@nixpkgs.nixlore.dev>
References: <289152@nixpkgs.nixlore.dev> <289152.patch.e759a00acfc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289152#discussion_r1491881815
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/figurine/default.nix b/pkgs/tools/misc/figurine/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +
> +let
> +  version = "1.3.0";
> +in
> +buildGoModule {
> +  pname = "figurine";
> +  inherit version;

```suggestion
buildGoModule rec {
  pname = "figurine";
  version = "1.3.0";
```

Mainly style. Both versions of that section of code accomplish the same.

`rec` here is just way more common.

And needed for the `ldflags` suggestion down below :)
