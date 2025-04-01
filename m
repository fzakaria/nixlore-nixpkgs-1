From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code2prompt: 1.1.0 -> 2.0.0+git-2025-03-31
Date: Tue, 01 Apr 2025 12:52:01 +0000
Message-ID: <395070.rc2022794422@nixpkgs.nixlore.dev>
In-Reply-To: <395070.patch.dbfa6b2faa0e@nixpkgs.nixlore.dev>
References: <395070@nixpkgs.nixlore.dev> <395070.patch.dbfa6b2faa0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395070#discussion_r2022794422
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
> @@ -4,31 +4,31 @@
> [...]
> -    hash = "sha256-KZqh0Vq4Mn56PhUO1JUzVpNBAGOZqUAsj31Cj5K+Lyk=";
> +    rev = "${commit}";
> +    hash = "sha256-/wU9Uq3/eeJ2HGJlMMnGgPCA40rx7KOG7F0eFGTbwPA=";
>    };
>  
>    cargoLock = {
> -    lockFile = ./Cargo.lock;
> +    lockFile = src + "/Cargo.lock";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-6hegqJdsDtwyf2AHuNAh0LtmJ8J2JluQBXPJ8Z+Aags=";
```
Remove cargoLock = { .. } section and replace with code above
