From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Thu, 30 Nov 2023 10:45:06 +0000
Message-ID: <270250.rc1410489203@nixpkgs.nixlore.dev>
In-Reply-To: <270250.patch.ed03ef9581ae@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.patch.ed03ef9581ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1410489203
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    owner = "nokyan";
> +    repo = "resources";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-OVz1vsmOtH/5sEuyl2BfDqG2/9D1HGtHA0FtPntKQT0=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs.src);

Does this work? The way I'm reading it is "inherit from finalAttrs.src: nothing". I guess ofborg will tell whenever it's ready, but maybe you could remove the hash, and see if it's still able to fetch the tarball? I believe it's supposed to be the following:

```suggestion
    inherit (finalAttrs) src;
```
