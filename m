From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Fri, 06 Sep 2024 03:41:29 +0000
Message-ID: <336638.rc1746472455@nixpkgs.nixlore.dev>
In-Reply-To: <336638.patch.b556d675aae1@nixpkgs.nixlore.dev>
References: <336638@nixpkgs.nixlore.dev> <336638.patch.b556d675aae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336638#discussion_r1746472455
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  meta = with lib; {
> +    description = "Wemeet - Tencent Video Conferencing";
> +    homepage = "https://wemeet.qq.com";
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ zincentimeter ];
> +    mainProgram = "wemeetapp";

`meta.mainProgram = "wemeetapp"` is set but `$out/bin/wemeetapp` is missing.

```console
$ NIXPKGS_ALLOW_UNFREE=1 nix build github:nixos/nixpkgs/pull/336638/head#wemeet --impure
$ tree -L 3 ./result
./result
├── opt
│   └── wemeet
│       ├── bin
│       ├── icons
│       ├── lib
│       ├── plugins
│       ├── resources
│       ├── translations
│       ├── wemeetapp.sh
│       └── wemeet.svg
└── share
    └── applications
        └── wemeetapp.desktop

11 directories, 3 files
$ NIXPKGS_ALLOW_UNFREE=1 nix run github:nixos/nixpkgs/pull/336638/head#wemeet --impure
error: unable to execute '/nix/store/0c9gfvbhapxz0ll2n78pvdhsgvjv4dca-wemeet-3.19.2.400/bin/wemeetapp': No such file or directory
```
