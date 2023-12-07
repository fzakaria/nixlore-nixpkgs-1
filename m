From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ff2mpv-go: init at 1.0.1
Date: Thu, 07 Dec 2023 05:00:25 +0000
Message-ID: <266098.rc1418352106@nixpkgs.nixlore.dev>
In-Reply-To: <266098.patch.a91d3a04d84d@nixpkgs.nixlore.dev>
References: <266098@nixpkgs.nixlore.dev> <266098.patch.a91d3a04d84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266098#discussion_r1418352106
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ff2mpv-go/package.nix b/pkgs/by-name/ff/ff2mpv-go/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-e/AuOA3isFTyBf97Zwtr16yo49UdYzvktV5PKB/eH/s=";
> +  };
> +
> +  vendorHash = null;
> +
> +  postPatch = ''
> +    sed -i -e 's,"mpv","${lib.getExe mpv}",' ff2mpv.go

```suggestion
    substituteInPlace ff2mpv.go --replace '"mpv"' '"${lib.getExe mpv}"' 
```
