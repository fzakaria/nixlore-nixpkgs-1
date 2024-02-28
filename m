From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.22
Date: Wed, 28 Feb 2024 09:36:58 +0000
Message-ID: <290212.rc1505645796@nixpkgs.nixlore.dev>
In-Reply-To: <290212.rc1497137234@nixpkgs.nixlore.dev>
References: <290212@nixpkgs.nixlore.dev> <290212.rc1497137234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290212#discussion_r1505645796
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

@kirillrdy I think the point here is that there are packages, specifically those related to Go development, which always need to be built with the latest toolchain version, as they otherwise can't be used with a newer toolchain (gopls, gotools, golangci-lint, ...).

There also was a short discussion about this in the Nix+Go matrix channel, where I proposed to introduce `buildGoLatestModule` to keep these packages working, but there wasn't much feedback and people suggested to rather bump the default.

Form a pure Go perspective, backward compatibility is assumed to guarantee that Go modules keep building with any newer toolchain, so I'd say in general, the default toolchain should just always be bumped to the latest Go version.

Packages that rely on Go internals and thus are not covered by backward compatibility promise should use a builder that contains the explicit Go version.
