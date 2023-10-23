From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-builder: support `x86_64-linux` on `aarch64`
Date: Mon, 23 Oct 2023 10:52:28 +0000
Message-ID: <262021.rc1368480107@nixpkgs.nixlore.dev>
In-Reply-To: <262021.patch.ab1f45f3d3b1@nixpkgs.nixlore.dev>
References: <262021@nixpkgs.nixlore.dev> <262021.patch.ab1f45f3d3b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262021#discussion_r1368480107
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -234,14 +234,20 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>            ] ++ modules;
>  
>            virtualisation.host = { inherit pkgs; };

```suggestion
          # If you need to override this, consider starting with the right Nixpkgs
          # in the first place, ie change `pkgs` in `pkgs.darwin.linux-builder`.
          # or if you're creating new wiring that's not `pkgs`-centric, perhaps use the
          # macos-builder profile directly.
          virtualisation.host = { inherit pkgs; };
```
