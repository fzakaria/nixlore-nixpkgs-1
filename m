From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.free-proxy: correct src and dependencies
Date: Mon, 15 Jul 2024 16:01:18 +0000
Message-ID: <327014.rc1678068705@nixpkgs.nixlore.dev>
In-Reply-To: <327014.rc1677975531@nixpkgs.nixlore.dev>
References: <327014@nixpkgs.nixlore.dev> <327014.rc1677975531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327014#discussion_r1678068705
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
> @@ -12,16 +13,16 @@ buildPythonPackage rec {
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "jundymerk";
> -    repo = "free-proxy";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-1hTOMbsL1089/yPZbAIs5OgjtEzCBlFv2hGi+u4hV/k=";
> +  src = fetchurl {
> +    # using fetchurl to avoid failed to find mirror error using fetchFromGitHub.

The short answer is, yes, your hash was wrong.

```
=> nurl https://github.com/jundymek/free-proxy/archive/refs/tags/1.1.1.tar.gz
$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:jundymek/free-proxy/6faf092b0bd66b5004dc2dd67f8272c311c61bbb
fetchFromGitHub {
  owner = "jundymek";
  repo = "free-proxy";
  rev = "6faf092b0bd66b5004dc2dd67f8272c311c61bbb";
  hash = "sha256-n4CdkbqLLAj+54mlVOhIuK75wAHZIlSSKNRM1OgsMS0=";
}
```

But I think your error has nothing to do with `fetchFromGitHub` itself.
