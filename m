From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Fri, 15 Nov 2024 10:31:27 +0000
Message-ID: <355919.c2478511902@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2478511902
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Well you would need to first apply [nodejs/node@a094a81](https://github.com/nodejs/node/commit/a094a8166cd772f89e92b5deef168e5e599fa815)
> 
> I mean this fails to apply. 🥲
> 
> ```diff
> diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
> index a34e53375e69..6a5b7626eb54 100644
> --- a/pkgs/development/web/nodejs/v23.nix
> +++ b/pkgs/development/web/nodejs/v23.nix
> @@ -53,5 +53,10 @@ buildNodejs {
>        hash = "sha256-gmIyiSyNzC3pClL1SM2YicckWM+/2tsbV1xv2S3d5G0=";
>        revert = true;
>      })
> +    # possible fix for https://github.com/NixOS/nixpkgs/issues/355919
> +    (fetchpatch2 {
> +      url = "https://github.com/nodejs/node/commit/a094a8166cd772f89e92b5deef168e5e599fa815.patch?full_index=1";
> +      hash = "sha256-Jwf5D/QvoKNN36IqWKnWYXIpHdkm/o1rmq+G+n05EG0=";
> +    })
>    ];
>  }
> ```

You need to fix the hash, you should get a different hash depending if you pass `revert=true` or not
