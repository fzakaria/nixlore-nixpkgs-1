From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-evtag: init at 2022.1
Date: Mon, 23 Nov 2026 14:27:32 +0000
Message-ID: <372317.rc4667143047@nixpkgs.nixlore.dev>
In-Reply-To: <372317.patch.adeea29b368b@nixpkgs.nixlore.dev>
References: <372317@nixpkgs.nixlore.dev> <372317.patch.adeea29b368b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372317#discussion_r4667143047
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-evtag/package.nix b/pkgs/by-name/gi/git-evtag/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  gitUpdater,
> +  versionCheckHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "git-evtag";
> +  version = "2022.1";
> +

From [nixpkgs-vet](https://github.com/NixOS/nixpkgs-vet):

> - Attribute `git-evtag` is a new package with `strictDeps` unset or set to `false`.
>   Please enable `strictDeps = true;` in pkgs/by-name/gi/git-evtag/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
> - Attribute `git-evtag` is a new package with `__structuredAttrs` unset or set to `false`.
>   Please enable `__structuredAttrs = true;` in pkgs/by-name/gi/git-evtag/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
>
> This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.

```suggestion

  strictDeps = true;
  __structuredAttrs = true;
  
```
