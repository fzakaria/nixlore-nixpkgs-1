From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Sat, 02 Nov 2024 16:13:38 +0000
Message-ID: <352621.c2453035022@nixpkgs.nixlore.dev>
In-Reply-To: <352621@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#issuecomment-2453035022
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the `Mach-O universal binary with 2 architectures` is a sign that the SA is a cached version, since the current nix patched makefile does not try to build multiple archs at all.



> The problem is that `sudo ./result/bin/yabai --load-sa` just asks the yabai daemon to load SA, the SA is from your running yabai daemon, not `./result/bin/yabai`.
> 
> The properly test this, your need something like:
> 
> ```
>   services.yabai.package =
>     (import
>       (builtins.fetchTarball {
>         url = "https://github.com/NixOS/nixpkgs/archive/03bffabd6b96e7b260e1136af03b95e2dcb1ea72.tar.gz";
>         sha256 = "";
>       })
>       {
>         system = "aarch64-darwin";
>       }
>     ).yabai;
> ```

I run the command while running ./result/yabai
