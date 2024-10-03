From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 14:00:47 +0000
Message-ID: <346043.rc1786281585@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.6986cab64be7@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.6986cab64be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786281585
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18810,14 +18810,22 @@ with pkgs;
>  
>    xcode-install = callPackage ../development/tools/xcode-install { };
>  
> -  xcodebuild = callPackage ../development/tools/xcbuild/wrapper.nix {
> +  xcbuild = callPackage ../by-name/xc/xcbuild/wrapper.nix {

The commit that initially moves this to `by-name` breaks the `by-name` contract. Perhaps `default.nix` should be renamed to `unwrapped.nix`, and `wrapper.nix` to `package.nix`, if you want to keep this intermediate commit. (A separate `nixfmt` commit would be nice in that case to make the diff of the refactor cleaner.)
