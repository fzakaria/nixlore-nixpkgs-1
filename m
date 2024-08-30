From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-dotnet-module: reintroduce tmpdir fix
Date: Fri, 30 Aug 2024 14:12:36 +0000
Message-ID: <338377.rc1738757108@nixpkgs.nixlore.dev>
In-Reply-To: <338377.patch.65293680d66a@nixpkgs.nixlore.dev>
References: <338377@nixpkgs.nixlore.dev> <338377.patch.65293680d66a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338377#discussion_r1738757108
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
> @@ -1,7 +1,14 @@
>  set -e
>  
> -tmp=$(mktemp -d)
> -trap 'chmod -R +w "$tmp" && rm -fr "$tmp"' EXIT

If I `cp -r /nix/store/[some package] foo && rm -rf foo`, I get 

```
rm: cannot remove 'foo/[...]': Permission denied
```

I believe it's when a file is in a readonly directory?
