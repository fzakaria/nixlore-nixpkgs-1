From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: fix build with clang 16
Date: Fri, 03 Nov 2023 15:40:03 +0000
Message-ID: <262580.r1713025733@nixpkgs.nixlore.dev>
In-Reply-To: <262580@nixpkgs.nixlore.dev>
References: <262580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262580#pullrequestreview-1713025733
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On b9e9e443 I do get a reproducable failure when trying to build `dante.override { inherit (llvmPackages_16) stdenv; }`:

```
checking for sa_len type... no
configure: WARNING: unable to obtain sa_len type, exiting
error: builder for '/nix/store/h9vpcpw4a6pb74hcv1dk5y17z9jy1877-dante-1.4.3.drv' failed with exit code 1;
```

With this PR it's fixed both with and without stdenv override.

Reviewed-by: toonn <toonn@users.noreply.github.com>
