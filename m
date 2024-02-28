From: "prmadev" <prmadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.22
Date: Wed, 28 Feb 2024 09:13:43 +0000
Message-ID: <290212.rc1505608635@nixpkgs.nixlore.dev>
In-Reply-To: <290212.rc1497137234@nixpkgs.nixlore.dev>
References: <290212@nixpkgs.nixlore.dev> <290212.rc1497137234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290212#discussion_r1505608635
X-GitHub-Login: prmadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25753,9 +25753,9 @@ with pkgs;
>    ### DEVELOPMENT / GO
>  
>    # the unversioned attributes should always point to the same go version
> -  go = go_1_21;
> -  buildGoModule = buildGo121Module;
> -  buildGoPackage = buildGo121Package;
> +  go = go_1_22;

> I once got a review ([link](https://github.com/NixOS/nixpkgs/pull/250345#discussion_r1299381294)), that we wait for the first point release instead of a big major bump. e.g if we are moving from go1.21 -> go1.22; we should prefer go1.22.1 instead of go1.22.0
> 
> /cc @zowoq

Since this wait is causing breakage in the toolchain, I strongly urge that unless we have a really good reason for waiting, not to wait.
@mfrw
