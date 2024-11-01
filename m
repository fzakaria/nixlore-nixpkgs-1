From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Fri, 01 Nov 2024 02:48:56 +0000
Message-ID: <352579.rc1825371193@nixpkgs.nixlore.dev>
In-Reply-To: <352579.patch.b97216bee63b@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev> <352579.patch.b97216bee63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#discussion_r1825371193
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
> @@ -15,11 +15,28 @@ buildGoModule rec {
> [...]
> +      --replace-fail "github.com/jbarham/go-cdb" "github.com/jbarham/cdb"
> +    substituteInPlace common/fulltext/searcher.go \
> +      --replace-fail "github.com/jbarham/go-cdb" "github.com/jbarham/cdb"
>    '';
>  
> -  vendorHash = null;
> +  patches = [
> +    ./0001-fix-build.patch

Explain what the patch has done in comment, instead of "fix build"
