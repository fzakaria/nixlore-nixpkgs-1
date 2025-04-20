From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coredns: 1.11.3 -> 1.12.1
Date: Sun, 20 Apr 2025 17:17:34 +0000
Message-ID: <400104.rc2051771264@nixpkgs.nixlore.dev>
In-Reply-To: <400104.patch.d79499bfffe3@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev> <400104.patch.d79499bfffe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104#discussion_r2051771264
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
> @@ -74,24 +74,25 @@ buildGoModule rec {
> [...]
>        # loopback interface is lo0 on macos
>        sed -E -i 's/\blo\b/lo0/' plugin/bind/setup_test.go
>  
>        # test is apparently outdated but only exhibits this on darwin
>        substituteInPlace test/corefile_test.go \
> -        --replace "TestCorefile1" "SkipCorefile1"
> +        --replace-fail "TestCorefile1" "SkipCorefile1"
>      '';

```suggestion

  __darwinAllowLocalNetworking = true;

```
Tests currently fail in the darwin sandbox (due to the network restrictions).
