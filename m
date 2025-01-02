From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.pulumi segmentation fault
Date: Thu, 02 Jan 2025 23:10:59 +0000
Message-ID: <351751.c2568504559@nixpkgs.nixlore.dev>
In-Reply-To: <351751@nixpkgs.nixlore.dev>
References: <351751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351751#issuecomment-2568504559
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found that pulumi depends on an older version of protobuf, and in nixpkgs we are only supposed to use the latest version. Here is the issue about upgrading protobuf on upstream. [pulumi/pulumi#16828](https://github.com/pulumi/pulumi/issues/16828)
> 
> In the mean while, if some one wants to use this package, I got it building with this overlay.
> 
> ```nix
> overlay = final: prev: {
>   pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
>     (final: prev: {
>       pulumi = prev.pulumi.override {
>         protobuf = final.protobuf4;
>         grpcio = final.grpcio.override { protobuf = final.protobuf4; };
>       };
>     })
>   ];
> };
> ```

I'm using this overlay and it's great, but FYI I think it causes a build error if you try to also install packages that use protobuf5. (I ended up not needing those packages, so I just dropped them from my config).
