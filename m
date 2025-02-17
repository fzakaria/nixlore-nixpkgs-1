From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyun-cli: 3.0.211 -> 3.0.252
Date: Mon, 17 Feb 2025 00:57:41 +0000
Message-ID: <382384.rc1957466265@nixpkgs.nixlore.dev>
In-Reply-To: <382384.patch.bc241eb40573@nixpkgs.nixlore.dev>
References: <382384@nixpkgs.nixlore.dev> <382384.patch.bc241eb40573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382384#discussion_r1957466265
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
> @@ -26,16 +28,20 @@ buildGoModule rec {
>      "-X github.com/aliyun/aliyun-cli/cli.Version=${version}"
>    ];
>  
> +  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
> +
>    postInstall = ''
> -    mv $out/bin/main $out/bin/aliyun
> +    install -Dm755 $out/bin/main $out/bin/aliyun

```
/nix/store/m95mdvs86kfb1f9qnapvls200dilzxj8-aliyun-cli-3.0.252
└── bin
    ├── aliyun
    └── main
```
