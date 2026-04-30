From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Fix systemd-vconsole-setup
Date: Thu, 30 Apr 2026 10:20:33 +0000
Message-ID: <299456.rc3167223437@nixpkgs.nixlore.dev>
In-Reply-To: <299456.patch.ed6c1b08f9ff@nixpkgs.nixlore.dev>
References: <299456@nixpkgs.nixlore.dev> <299456.patch.ed6c1b08f9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299456#discussion_r3167223437
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -197,6 +200,7 @@ in
>              "${config.boot.initrd.systemd.package}/lib/systemd/systemd-vconsole-setup"
>              "${config.boot.initrd.systemd.package.kbd}/bin/setfont"
>              "${config.boot.initrd.systemd.package.kbd}/bin/loadkeys"
> +            "${config.boot.initrd.systemd.package.kbd.gzip}/bin/gzip" # Fonts and keyboard layouts are compressed

This line might not be needed, at least in my testing? Right now it breaks [eval](https://github.com/NixOS/nixpkgs/actions/runs/25117448619/job/73608582158?pr=299456):
```
error: attribute 'gzip' missing
       >        at /nix/store/sdsz08h32v2h7aqyx55z395lh2xn8yz4-source/nixos/modules/config/console.nix:203:16:
       >           202|             "${config.boot.initrd.systemd.package.kbd}/bin/loadkeys"
       >           203|             "${config.boot.initrd.systemd.package.kbd.gzip}/bin/gzip" # Fonts and keyboard layouts are compressed
       >              |                ^
       >           204|           ]
       > Command exited with non-zero status 1
```
