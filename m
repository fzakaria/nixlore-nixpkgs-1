From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-window-wayland: 6108ad3df8e157965a43566fa35cdaf144b1c51b -> unstable-2024-10-08; switch to fetchCargoVendor
Date: Sat, 23 Nov 2024 11:35:55 +0000
Message-ID: <358396.rc1855177376@nixpkgs.nixlore.dev>
In-Reply-To: <358396.patch.46c222a1211d@nixpkgs.nixlore.dev>
References: <358396@nixpkgs.nixlore.dev> <358396.patch.46c222a1211d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358396#discussion_r1855177376
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix b/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix
> @@ -4,36 +4,47 @@
> [...]
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration
> +    ]
> +    ++ lib.optionals stdenv.isLinux [
> +      wayland
> +    ];
>  
>    meta = with lib; {

```suggestion
  meta = {
```

Nit: since you're refactoring most of the package already, might as well remove this nested `with lib;` statement. Not a blocker though.
