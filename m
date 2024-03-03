From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iomelt: fix broken urls, reformat
Date: Sun, 03 Mar 2024 14:07:32 +0000
Message-ID: <289786.rc1510283176@nixpkgs.nixlore.dev>
In-Reply-To: <289786.rc1504945574@nixpkgs.nixlore.dev>
References: <289786@nixpkgs.nixlore.dev> <289786.rc1504945574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289786#discussion_r1510283176
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iomelt/default.nix b/pkgs/os-specific/linux/iomelt/default.nix
> @@ -17,11 +21,13 @@ in stdenv.mkDerivation {
>        --replace /usr $out
>    '';
>  
> +  nativeBuildInputs = [ makeBinaryWrapper ];

can you double check ? I commented this line in your pr, rebuilt, and got:
```
result
├── bin
│   ├── iomelt -> iomelt-0.7
│   └── iomelt-0.7
└── share
    └── man
        └── man1
            └── iomelt.1.gz
```
