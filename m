From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.22
Date: Wed, 28 Feb 2024 09:30:05 +0000
Message-ID: <290212.rc1505632341@nixpkgs.nixlore.dev>
In-Reply-To: <290212.rc1497137234@nixpkgs.nixlore.dev>
References: <290212@nixpkgs.nixlore.dev> <290212.rc1497137234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290212#discussion_r1505632341
X-GitHub-Login: katexochen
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

> my understanding is from 1.21 go version listed in go.mod is treated as requirement. How does this work ? did nixpkgs somehow changed that behavior. Shouldn't all packages listing go 1.21 in go.mod stop building ?

@kirillrdy To my understanding, the go version in go.mod is not an exact requirement and never was. It describes the toolchain _feature set_ needed to build this Go module. Starting from Go 1.21, this is strictly enforced for the module and its transitive dependencies. From the [release notes](https://tip.golang.org/doc/go1.21#tools):

> Go 1.21 now reads the go line in a go.work or go.mod file as a strict minimum requirement
