From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Tue, 22 Oct 2024 00:02:42 +0000
Message-ID: <342365.rc1809674894@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1809649213@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1809649213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1809674894
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,320 @@
> [...]
> +    pname = "assets";
> +    version = deps.edopro-version;
> +
> +    src = fetchzip {
> +      url = "https://github.com/ProjectIgnis/edopro-assets/releases/download/${deps.edopro-version}/ProjectIgnis-EDOPro-${deps.edopro-version}-linux.tar.gz";
> +      sha256 = deps.assets-hash;
> +    };
> +  };

```nix
assets = {
  pname = "...";
  version = "...";

  src = fetchzip { /* ... */ };
};
```
->
```nix
assets = fetchzip { /* ... */ };
```
