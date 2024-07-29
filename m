From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Mon, 29 Jul 2024 01:23:52 +0000
Message-ID: <328980.rc1694404645@nixpkgs.nixlore.dev>
In-Reply-To: <328980.patch.3482c1135c52@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.patch.3482c1135c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1694404645
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -11,6 +11,13 @@ let
> [...]
>    };
>  
> +  # Set the correct string to download either the binary for
> +  # the cpu version of the torch package, or the
> +  # the cuda-enabled version.
> +  # To use gpu acceleration, set `config.cudaSupport = true;`
> +  # when importing nixpkgs in your shell
> +  accel = if pkgs.config.cudaSupport then "cu118" else "cpu";

Could we move this inside the torch `let` statement like this:

```
    torch = let
       accel = if pkgs.config.cudaSupport then "cu118" else "cpu";
       binary_sha = if pkgs.config.cudaSupport then
         "sha256-a80sG89C0svZzkjNRpY0rTR2P1JdvKAbWDGIIghsv2Y=" else
         "sha256-qUn8Rot6ME7iTvtNd52iw3ebqMnpLz7kwl/9GoPHD+I=";
      in
```

Separating them will make maintenance a bit harder, and no other package is going to need the strings "cu118" vs "cpu".
