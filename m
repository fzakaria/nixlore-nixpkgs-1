From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: fix on aarch64-darwin
Date: Wed, 17 Jan 2024 19:11:27 +0000
Message-ID: <281218.rc1456343078@nixpkgs.nixlore.dev>
In-Reply-To: <281218.patch.32d613548ee3@nixpkgs.nixlore.dev>
References: <281218@nixpkgs.nixlore.dev> <281218.patch.32d613548ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281218#discussion_r1456343078
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -219,7 +219,7 @@ python3.pkgs.buildPythonApplication rec {
>      # oggvideotools is broken on Darwin, please put it back when it will be fixed?
>      ++ lib.optionals stdenv.isLinux [ oggvideotools ]
>      # This doesn't work on aarch64-darwin
> -    ++ lib.optionals (stdenv.hostPlatform != "aarch64-darwin") [ gnumeric ]
> +    ++ lib.optionals (stdenv.system != "aarch64-darwin") [ gnumeric ]

```suggestion
    ++ lib.optionals (stdenv.hostPlatform.system != "aarch64-darwin") [ gnumeric ]
```

no?
