From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: init at 4.2.1
Date: Tue, 09 Jan 2024 00:33:46 +0000
Message-ID: <277646.rc1445510053@nixpkgs.nixlore.dev>
In-Reply-To: <277646.patch.5369d84405a1@nixpkgs.nixlore.dev>
References: <277646@nixpkgs.nixlore.dev> <277646.patch.5369d84405a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277646#discussion_r1445510053
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  platform = if stdenv.isLinux then "linux"
> +             else if stdenv.isDarwin then "macosx"
> +             else if stdenv.isWindows then "windows"
> +             else throw "unsupported platform";
> +  arch = if stdenv.isx86_64 then "x86-64"
> +         else if stdenv.isAarch64 then "aarch64"
> +         else if stdenv.isArmv7a then "armv7a"
> +         else throw "unsupported arch";

This can be written more clearly using an attrset, specially because it seems you only use this value as `${platform}-${arch}`:

```suggestion
  systen = {
    x86_64-linux = "linux-x86-64";
    aarch64-linux = "linux-aarch64";
  }.${stdenv.system} or throw "unsupported system: ${stdenv.system}";
```
