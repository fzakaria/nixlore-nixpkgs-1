From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.0 -> 1.5.1-unstable-2024-04-01
Date: Sun, 07 Apr 2024 04:32:00 +0000
Message-ID: <298527.rc1554813758@nixpkgs.nixlore.dev>
In-Reply-To: <298527.patch.36e4dfdaac2f@nixpkgs.nixlore.dev>
References: <298527@nixpkgs.nixlore.dev> <298527.patch.36e4dfdaac2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298527#discussion_r1554813758
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -2,16 +2,21 @@
> [...]
> -    sha256 = "sha256-xqbFBRzBfTwSdkC8e85yANdVA45G6E1FYlTXP8QfVIk=";
> +    #rev = "v${version}";
> +    rev = "ef69b8d9da3a97b73896516ee12680d0edae3053";
> +    sha256 = "sha256-GkETbDaZ2md3Mzn+GggkuCxd9WAIgRKaoBd1J7az9D8=";
>    };
>  
> -  cargoHash = "sha256-Y2Zgo/VAJxzQd2cXxyiJS5AqcVRClAuUsEogivK3EJw=";
> +  cargoHash = "sha256-8Hf0gBUFhN6X+/UpBNHrEP5EAFcWrUfIe5EhYQ5Rlno=";

The [build is failing](https://github.com/NixOS/nixpkgs/pull/298527/checks?check_run_id=23020867251) because the vendor hash is wrong:
```
error: hash mismatch in fixed-output derivation '/nix/store/zklirqjqwpkv5xybd000w4ivhw0ddkwy-tere-1.5.1_git-ef69b8-vendor.tar.gz.drv':
         specified: sha256-8Hf0gBUFhN6X+/UpBNHrEP5EAFcWrUfIe5EhYQ5Rlno=
            got:    sha256-a+S7voYhUlHoE8w0ZMKool9/0ehssLnGYB5IDo7J6Qs=
```
