From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Invisible window on GNOME Wayland
Date: Mon, 05 May 2025 07:37:18 +0000
Message-ID: <404160.c2850154915@nixpkgs.nixlore.dev>
In-Reply-To: <404160@nixpkgs.nixlore.dev>
References: <404160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404160#issuecomment-2850154915
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried these:

```bash
env --unset NIXOS_OZONE_WL NIXPKGS_ALLOW_UNFREE=1 ELECTRON_OZONE_PLATFORM_HINT=auto nix run --impure nixpkgs/nixos-unstable#vscode^C
env --unset ELECTRON_OZONE_PLATFORM_HINT NIXPKGS_ALLOW_UNFREE=1 NIXOS_OZONE_WL=1 nix run --impure nixpkgs/nixos-unstable#vscode
```

Both of them leave some background vscode processes, but don't open any window. Not even in that weird "invisible" way; just nothing.
