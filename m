From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Wed, 28 Aug 2024 16:23:53 +0000
Message-ID: <336646.rc1734974938@nixpkgs.nixlore.dev>
In-Reply-To: <336646.patch.30a4e6db2a30@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev> <336646.patch.30a4e6db2a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#discussion_r1734974938
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffts/package.nix b/pkgs/by-name/ff/ffts/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCURRENT_GIT_VERSION=${lib.substring 0 7 src.rev}"
> +    "-DENABLE_SHARED=ON"
> +    "-Wno-deprecated"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
See https://github.com/NixOS/nixpkgs/issues/208242
You are already using `lib.maintainers` and `lib.platforms` :)
