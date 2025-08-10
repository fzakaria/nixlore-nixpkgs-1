From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Sun, 10 Aug 2025 08:06:12 +0000
Message-ID: <293498.rc2265167669@nixpkgs.nixlore.dev>
In-Reply-To: <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r2265167669
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  appName ? ".",
> +  nativeBuildInputs ? [ ],
> +  sourceRoot ? ".",
> +  ...
> +}@args:
> +
> +let
> +  unpackDmgPkg = makeSetupHook {

Also why not using `undmg` to un-package dmgs and then creating a separate hook like unpkg that use the both hooks? This would give more flexibility if a user wanted to use outside of `install-binary-package`.
