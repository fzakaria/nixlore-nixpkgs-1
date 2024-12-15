From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container-structure-test: 1.19.1 -> 1.19.3 and build from source
Date: Sun, 15 Dec 2024 18:30:16 +0000
Message-ID: <351265.rc1885800314@nixpkgs.nixlore.dev>
In-Reply-To: <351265.patch.3d9abebfc765@nixpkgs.nixlore.dev>
References: <351265@nixpkgs.nixlore.dev> <351265.patch.3d9abebfc765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351265#discussion_r1885800314
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container-structure-test/package.nix b/pkgs/by-name/co/container-structure-test/package.nix
> @@ -1,49 +1,49 @@
> [...]
> +  vendorHash = "sha256-pBq76HJ+nluOMOs9nqBKp1mr1LuX2NERXo48g8ezE9k=";
>  
> -  dontUnpack = true;
> +  subPackages = [ "cmd/container-structure-test" ];
> +  ldflags = [ "-X github.com/${src.owner}/${src.repo}/pkg/version.version=${version}" ];
> +  preBuild = ''
> +    ldflags+=" -X github.com/${src.owner}/${src.repo}/pkg/version.buildDate=$(date +'%Y-%m-%dT%H:%M:%SZ')"
> +  '';

```suggestion
  ldflags = [
    "-X github.com/${src.owner}/${src.repo}/pkg/version.version=${version}"
    "-X github.com/${src.owner}/${src.repo}/pkg/version.buildDate=1970-01-01T00:00:00Z"
  ];
```
Otherwise the build is not reproducible.
