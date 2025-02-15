From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Sat, 15 Feb 2025 15:54:06 +0000
Message-ID: <381975.rc1957143622@nixpkgs.nixlore.dev>
In-Reply-To: <381975.patch.656aeb87bf55@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.patch.656aeb87bf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1957143622
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10988,6 +10988,8 @@ self: super: with self; {
>  
>    pyzipper = callPackage ../development/python-modules/pyzipper { };
>  
> +  pyzstd = callPackage ../development/python-modules/pyzstd { };

```suggestion
  pyzstd = callPackage ../development/python-modules/pyzstd { inherit (pkgs) zstd; };
```
or something similar, `c-zstd = zstd`.
