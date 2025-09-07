From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Sun, 07 Sep 2025 11:35:18 +0000
Message-ID: <293498.rc2328644817@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc2265167669@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc2265167669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r2328644817
X-GitHub-Login: dwt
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

Would be easy to use `passthru` to expose this. I kind of like the fact this is not spread all over nixpgks.
