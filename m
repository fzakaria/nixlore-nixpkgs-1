From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citations: 0.5.2 -> 0.6.2 fix build
Date: Tue, 05 Dec 2023 18:52:13 +0000
Message-ID: <272225.rc1416145495@nixpkgs.nixlore.dev>
In-Reply-To: <272225.rc1415753863@nixpkgs.nixlore.dev>
References: <272225@nixpkgs.nixlore.dev> <272225.rc1415753863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272225#discussion_r1416145495
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/citations/default.nix b/pkgs/applications/misc/citations/default.nix
> @@ -22,21 +22,18 @@
> [...]
>      repo = finalAttrs.pname;
>      rev = finalAttrs.version;
> -    hash = "sha256-QofsVqulFMiyYKci2vHdQAUJoIIgnPyTRizoBDvYG+g=";
> +    hash = "sha256-RV9oQcXzRsNcvZc/8Xt7qZ/88DvHofC2Av0ftxzeF6Q=";
>    };
>  
>    cargoDeps = rustPlatform.importCargoLock {
>      lockFile = ./Cargo.lock;

Ah, right. You should use

```nix
  cargoDeps = rustPlatform.fetchCargoTarball {
    inherit src;
    name = "${pname}-${version}";
    hash = "sha256-xxx";
  };
```
