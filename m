From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-builder: support `x86_64-linux` on `aarch64`
Date: Mon, 23 Oct 2023 10:47:37 +0000
Message-ID: <262021.rc1368475213@nixpkgs.nixlore.dev>
In-Reply-To: <262021.rc1368459831@nixpkgs.nixlore.dev>
References: <262021@nixpkgs.nixlore.dev> <262021.rc1368459831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262021#discussion_r1368475213
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -234,14 +234,20 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>            ] ++ modules;
>  
>            virtualisation.host = { inherit pkgs; };

If they want a different host packages, they shouldn't be starting out with the wrong host packages in the first place.
Instead of `pkgs.darwin.linux-builder`, they should call `someOtherPkgs.darwin.linux-builder`.
This line does not apply to the general module, but only to the package.

Indeed they could `lib.mkForce` as a last resort, but they should really just clean up their code by either using the right Nixpkgs in the first place, or by using the module directly, which also bypasses this.
